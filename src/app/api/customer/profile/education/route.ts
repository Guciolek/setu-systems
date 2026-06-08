import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import {
  addEducation,
  requireValidCsrf,
} from "@/lib/customerPortalRepository";

export async function POST(request: Request) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    requireValidCsrf(request, session);
    const payload = await request.json();
    const profile = await addEducation(session.customer_id, payload);
    return NextResponse.json({ profile });
  } catch (error) {
    return customerJsonError(error);
  }
}
