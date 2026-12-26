import { NextResponse } from "next/server";
import { assertSameOrigin, clientKey, createSession, rateLimit, verifySecret } from "@/lib/auth";
import { sqlOne } from "@/lib/db";
import type { ClubRow } from "@/lib/players";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!rateLimit(clientKey(request, "club-login"), 10, 15 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiados intentos." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  const slug = String(body.slug ?? "").trim();
  const code = String(body.code ?? "").trim().toUpperCase();
  const club = await sqlOne<ClubRow>(
    "select id, name, slug, city, affiliated, access_code_hash from clubs where slug = $1",
    [slug],
  );
  if (!club?.access_code_hash || !(await verifySecret(code, club.access_code_hash))) {
    return NextResponse.json({ error: "Club o código incorrecto." }, { status: 401 });
  }
  await createSession("club", club.id, 7);
  return NextResponse.json({ ok: true });
}
