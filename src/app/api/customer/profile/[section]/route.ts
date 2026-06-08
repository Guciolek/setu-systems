import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import {
  requireValidCsrf,
  updateCustomerProfileSection,
} from "@/lib/customerPortalRepository";

export async function PATCH(
  request: Request,
  context: { params: Promise<{ section: string }> },
) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    requireValidCsrf(request, session);
    const { section } = await context.params;
    const payload = await request.json();
    const profile = await updateCustomerProfileSection(session.customer_id, section, payload);
    return NextResponse.json({ profile });
  } catch (error) {
    return customerJsonError(error);
  }
}
