import { cookies } from "next/headers";
import { NextResponse } from "next/server";
import { customerSessionCookieName } from "@/lib/constants";
import {
  getCustomerSession,
  type CustomerSession,
} from "@/lib/customerPortalRepository";

export async function getCurrentCustomerSession(): Promise<CustomerSession | null> {
  const cookieStore = await cookies();
  return getCustomerSession(cookieStore.get(customerSessionCookieName)?.value);
}

export async function requireCustomerSession() {
  const session = await getCurrentCustomerSession();
  if (!session) {
    return {
      session: null,
      response: NextResponse.json({ error: "Unauthorized" }, { status: 401 }),
    };
  }

  return { session, response: null };
}

export function customerCookieOptions(maxAge: number) {
  return {
    httpOnly: true,
    sameSite: "lax" as const,
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge,
  };
}
