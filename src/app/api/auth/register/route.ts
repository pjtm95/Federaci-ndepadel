import { NextResponse } from "next/server";
import { createSession, hashSecret, rateLimit, clientKey, assertSameOrigin } from "@/lib/auth";
import { sqlOne } from "@/lib/db";
import { getPlayerByEmail } from "@/lib/players";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!rateLimit(clientKey(request, "register"), 8, 60 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiados intentos. Espera un momento." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  const full_name = String(body.full_name ?? "").trim();
  const email = String(body.email ?? "").trim().toLowerCase();
  const password = String(body.password ?? "");
  const phone = String(body.phone ?? "").trim();
  const city = String(body.city ?? "").trim();
  const club_name = String(body.club_name ?? "").trim();
  const category = String(body.category ?? "Intermedio").trim();
  if (full_name.length < 3 || full_name.length > 80) {
    return NextResponse.json({ error: "Escribe tu nombre completo." }, { status: 400 });
  }
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    return NextResponse.json({ error: "Correo no válido." }, { status: 400 });
  }
  if (password.length < 8) return NextResponse.json({ error: "La contraseña debe tener al menos 8 caracteres." }, { status: 400 });
  if (phone.length < 8 || phone.length > 20) return NextResponse.json({ error: "WhatsApp/teléfono no válido." }, { status: 400 });
  if (await getPlayerByEmail(email)) return NextResponse.json({ error: "Ese correo ya está registrado." }, { status: 409 });
  const password_hash = await hashSecret(password);
  const player = await sqlOne<{ id: number }>(
    `insert into players (email, password_hash, full_name, phone, city, club_name, category, status)
     values ($1,$2,$3,$4,$5,$6,$7,'normal') returning id`,
    [email, password_hash, full_name, phone, city, club_name, category],
  );
  if (!player) return NextResponse.json({ error: "No se pudo crear la cuenta." }, { status: 500 });
  await createSession("player", player.id);
  return NextResponse.json({ ok: true });
}
