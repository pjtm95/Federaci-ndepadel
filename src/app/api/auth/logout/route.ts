import { NextResponse } from "next/server";
import { clearSession, assertSameOrigin } from "@/lib/auth";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  await clearSession("player");
  return NextResponse.json({ ok: true });
}
