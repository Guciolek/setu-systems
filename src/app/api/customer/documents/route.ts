import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import {
  addDocument,
  listDocuments,
  requireValidCsrf,
} from "@/lib/customerPortalRepository";

export async function GET() {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    const documents = await listDocuments(session.customer_id);
    return NextResponse.json({ documents });
  } catch (error) {
    return customerJsonError(error);
  }
}

export async function POST(request: Request) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    requireValidCsrf(request, session);
    const form = await request.formData();
    const file = form.get("file");
    if (!(file instanceof File)) {
      return NextResponse.json({ error: "Choose a file to upload." }, { status: 422 });
    }
    const documents = await addDocument(session.customer_id, file, form.get("kind"));
    return NextResponse.json({ documents });
  } catch (error) {
    return customerJsonError(error);
  }
}
