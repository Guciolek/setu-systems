import { NextRequest, NextResponse } from "next/server";
import { getSupportTicketStatus } from "@/lib/supportRepository";

export async function GET(
  _request: NextRequest,
  { params }: { params: Promise<{ number: string }> },
) {
  const { number } = await params;
  const ticket = await getSupportTicketStatus(decodeURIComponent(number));

  if (!ticket) {
    return NextResponse.json({ error: "Ticket not found" }, { status: 404 });
  }

  return NextResponse.json({ ticket });
}
