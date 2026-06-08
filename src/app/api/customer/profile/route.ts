import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import { getCustomerProfile } from "@/lib/customerPortalRepository";

export async function GET() {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    const profile = await getCustomerProfile(session.customer_id);
    return NextResponse.json({ profile });
  } catch (error) {
    return customerJsonError(error);
  }
}
