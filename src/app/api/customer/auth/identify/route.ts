import { NextResponse } from "next/server";
import { customerPreAuthCookieName } from "@/lib/constants";
import { customerCookieOptions } from "@/lib/customerAuth";
import { customerJsonError, requestIpKey } from "@/lib/customerApi";
import { identifyCustomer } from "@/lib/customerPortalRepository";

export async function POST(request: Request) {
  try {
    const payload = await request.json();
    const result = await identifyCustomer({
      method: String(payload.method ?? ""),
      value: String(payload.value ?? ""),
      ipKey: requestIpKey(request),
    });
    const response = NextResponse.json({ status: result.status });
    if (result.preAuthCookie) {
      response.cookies.set(customerPreAuthCookieName, result.preAuthCookie, customerCookieOptions(10 * 60));
    } else {
      response.cookies.set(customerPreAuthCookieName, "", customerCookieOptions(0));
    }
    return response;
  } catch (error) {
    return customerJsonError(error);
  }
}
