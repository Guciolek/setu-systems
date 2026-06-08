import { NextRequest, NextResponse } from "next/server";
import { getCurrentUser } from "@/lib/auth";
import { createSupportTicket } from "@/lib/supportRepository";

export async function POST(request: NextRequest) {
  try {
    const payload = await request.json().catch(() => ({}));
    const user = await getCurrentUser().catch(() => null);
    const ticket = await createSupportTicket({
      ...payload,
      reporterType: user ? "team" : payload.reporterType,
      reporterRef: user?.email ?? payload.reporterRef,
      context: {
        ...(payload.context && typeof payload.context === "object" ? payload.context : {}),
        userAgent: request.headers.get("user-agent") ?? "",
      },
    });

    return NextResponse.json({
      ticket_number: ticket.ticket_number,
      status: ticket.status,
      priority: ticket.priority,
    }, { status: 201 });
  } catch (error) {
    return NextResponse.json(
      { error: error instanceof Error ? error.message : "Unable to create support ticket" },
      { status: 400 },
    );
  }
}
