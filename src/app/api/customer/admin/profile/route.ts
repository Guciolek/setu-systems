import crypto from "node:crypto";
import { NextResponse } from "next/server";
import { getCurrentUser } from "@/lib/auth";
import { customerJsonError } from "@/lib/customerApi";
import { getStaffCustomerProfile } from "@/lib/customerPortalRepository";

const FINANCE_COOKIE_NAME = "setu_portal_session";

function signFinancePayload(payload: string) {
  const secret = process.env.AUTH_SESSION_SECRET?.trim() || "dev-only-change-me";
  return crypto.createHmac("sha256", secret).update(payload).digest("base64url");
}

function parseCookieHeader(header = "") {
  return header
    .split(";")
    .map((part) => part.trim())
    .filter(Boolean)
    .reduce<Record<string, string>>((cookies, part) => {
      const separatorIndex = part.indexOf("=");
      if (separatorIndex < 0) return cookies;
      cookies[part.slice(0, separatorIndex)] = decodeURIComponent(part.slice(separatorIndex + 1));
      return cookies;
    }, {});
}

function hasFinanceSession(request: Request) {
  const cookieValue = parseCookieHeader(request.headers.get("cookie") ?? "")[FINANCE_COOKIE_NAME];
  if (!cookieValue) return false;
  const separatorIndex = cookieValue.lastIndexOf(".");
  if (separatorIndex < 0) return false;
  const payload = cookieValue.slice(0, separatorIndex);
  const signature = cookieValue.slice(separatorIndex + 1);
  const expected = signFinancePayload(payload);
  const left = Buffer.from(signature);
  const right = Buffer.from(expected);
  if (left.length !== right.length || !crypto.timingSafeEqual(left, right)) return false;

  try {
    const session = JSON.parse(Buffer.from(payload, "base64url").toString("utf8"));
    const ttlMs = 1000 * 60 * 60 * 24 * 7;
    const configuredUsername = process.env.PORTAL_USERNAME?.trim() || "admin";
    return session?.username === configuredUsername && Date.now() - Number(session.issuedAt) <= ttlMs;
  } catch {
    return false;
  }
}

export async function GET(request: Request) {
  try {
    const discoverUser = await getCurrentUser();
    const allowed = Boolean(discoverUser) || hasFinanceSession(request);
    if (!allowed) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
    }

    const url = new URL(request.url);
    const result = await getStaffCustomerProfile({
      customerId: url.searchParams.get("customerId"),
      email: url.searchParams.get("email"),
    });
    return NextResponse.json(result);
  } catch (error) {
    return customerJsonError(error);
  }
}
