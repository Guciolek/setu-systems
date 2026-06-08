import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import { listCustomerReferrals } from "@/lib/customerPortalRepository";

export async function GET() {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    const referrals = await listCustomerReferrals(session.customer_id);
    return NextResponse.json({ referrals });
  } catch (error) {
    return customerJsonError(error);
  }
}
