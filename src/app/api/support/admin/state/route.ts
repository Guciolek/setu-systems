import { NextResponse } from "next/server";
import { requireUser } from "@/lib/auth";
import { listSupportAdminState } from "@/lib/supportRepository";

export async function GET() {
  const { user, response } = await requireUser();
  if (response) return response;

  if (user?.role !== "admin") {
    return NextResponse.json({ error: "Support admin access required" }, { status: 403 });
  }

  return NextResponse.json({
    user,
    state: await listSupportAdminState(),
  });
}
