import { NextResponse } from "next/server";
import { getCurrentCustomerSession } from "@/lib/customerAuth";

export async function GET() {
  const session = await getCurrentCustomerSession();
  if (!session) {
    return NextResponse.json({ customer: null });
  }

  return NextResponse.json({
    customer: {
      customer_id: session.customer_id,
      name: session.full_name,
      customer_code: session.customer_code,
    },
    csrfToken: session.csrfToken,
  });
}
