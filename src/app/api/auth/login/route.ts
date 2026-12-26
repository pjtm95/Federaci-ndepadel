import { NextResponse } from "next/server";
import { createSession, verifySecret, rateLimit, clientKey, assertSameOrigin } from "@/lib/auth";
import { getPlayerByEmail } from "@/lib/players";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!rateLimit(clientKey(request, "login"), 12, 15 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiados intentos. Espera un momento." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  const email = String(body.email ?? "").trim().toLowerCase();
  const password = String(body.password ?? "");
  const player = await getPlayerByEmail(email);
  if (!player || !(await verifySecret(password, player.password_hash))) {
    return NextResponse.json({ error: "Correo o contraseña incorrectos." }, { status: 401 });
  }
  await createSession("player", player.id);
  return NextResponse.json({ ok: true });
}
