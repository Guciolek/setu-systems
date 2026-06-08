import { NextResponse } from "next/server";
import { requireCustomerSession } from "@/lib/customerAuth";
import { customerJsonError } from "@/lib/customerApi";
import { getDocumentForDownload } from "@/lib/customerPortalRepository";

export async function GET(
  _request: Request,
  context: { params: Promise<{ id: string }> },
) {
  const { session, response } = await requireCustomerSession();
  if (response) return response;

  try {
    const { id } = await context.params;
    const document = await getDocumentForDownload(session.customer_id, id);
    return new NextResponse(document.buffer, {
      headers: {
        "Content-Type": document.content_type || "application/octet-stream",
        "Content-Disposition": `attachment; filename="${document.filename.replace(/"/g, "")}"`,
        "Cache-Control": "private, no-store",
      },
    });
  } catch (error) {
    return customerJsonError(error);
  }
}
