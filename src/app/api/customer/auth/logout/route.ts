import { NextResponse } from "next/server";
import { customerSessionCookieName } from "@/lib/constants";
import { customerCookieOptions, requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import { requireValidCsrf, revokeCustomerSession } from "@/lib/customerPortalRepository";

export async function POST(request: Request) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    requireValidCsrf(request, session);
    await revokeCustomerSession(session);
    const nextResponse = NextResponse.json({ ok: true });
    nextResponse.cookies.set(customerSessionCookieName, "", customerCookieOptions(0));
    return nextResponse;
  } catch (error) {
    return customerJsonError(error);
  }
}
