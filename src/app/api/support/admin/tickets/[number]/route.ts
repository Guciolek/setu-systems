import { NextRequest, NextResponse } from "next/server";
import { requireUser } from "@/lib/auth";
import { updateSupportTicketAction } from "@/lib/supportRepository";

export async function PATCH(
  request: NextRequest,
  { params }: { params: Promise<{ number: string }> },
) {
  const { user, response } = await requireUser();
  if (response) return response;

  if (user?.role !== "admin") {
    return NextResponse.json({ error: "Support admin access required" }, { status: 403 });
  }

  const { number } = await params;
  const payload = await request.json().catch(() => ({}));
  const ticket = await updateSupportTicketAction({
    ticketNumber: decodeURIComponent(number),
    action: String(payload.action ?? ""),
    note: typeof payload.note === "string" ? payload.note : undefined,
    actor: user.email,
  });

  if (!ticket) {
    return NextResponse.json({ error: "Ticket not found" }, { status: 404 });
  }

  return NextResponse.json({ ticket });
}
