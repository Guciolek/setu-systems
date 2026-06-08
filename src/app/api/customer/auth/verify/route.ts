import { NextResponse } from "next/server";
import { customerPreAuthCookieName, customerSessionCookieName } from "@/lib/constants";
import { customerCookieOptions } from "@/lib/customerAuth";
import { customerJsonError, requestIpKey } from "@/lib/customerApi";
import {
  makeSessionCookieValue,
  parsePreAuthCookie,
  verifyCustomerOtp,
} from "@/lib/customerPortalRepository";

export async function POST(request: Request) {
  try {
    const payload = await request.json();
    const preAuthHeader = request.headers.get("cookie") ?? "";
    const preAuthCookie = preAuthHeader
      .split(";")
      .map((part) => part.trim())
      .find((part) => part.startsWith(`${customerPreAuthCookieName}=`))
      ?.slice(customerPreAuthCookieName.length + 1);
    const otpId = parsePreAuthCookie(preAuthCookie);
    if (!otpId) {
      return NextResponse.json({ error: "The code is invalid or expired." }, { status: 401 });
    }

    const session = await verifyCustomerOtp(otpId, String(payload.otp ?? ""), requestIpKey(request));
    const response = NextResponse.json({
      customer: {
        customer_id: session.customer_id,
        name: session.full_name,
        customer_code: session.customer_code,
      },
      csrfToken: session.csrfToken,
    });
    response.cookies.set(customerSessionCookieName, makeSessionCookieValue(session), customerCookieOptions(14 * 24 * 60 * 60));
    response.cookies.set(customerPreAuthCookieName, "", customerCookieOptions(0));
    return response;
  } catch (error) {
    return customerJsonError(error);
  }
}
