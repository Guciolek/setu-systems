import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import {
  removeEducation,
  requireValidCsrf,
} from "@/lib/customerPortalRepository";

export async function DELETE(
  request: Request,
  context: { params: Promise<{ id: string }> },
) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    requireValidCsrf(request, session);
    const { id } = await context.params;
    await removeEducation(session.customer_id, id);
    return NextResponse.json({ ok: true });
  } catch (error) {
    return customerJsonError(error);
  }
}
