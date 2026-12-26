import { NextResponse } from "next/server";
import {
  adminPasswordConfigured,
  assertSameOrigin,
  clientKey,
  createSession,
  rateLimit,
  verifyAdminPassword,
} from "@/lib/auth";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!adminPasswordConfigured()) {
    return NextResponse.json(
      { error: "El panel está bloqueado hasta configurar FNPH_ADMIN_PASSWORD." },
      { status: 503 },
    );
  }
  if (!rateLimit(clientKey(request, "admin-login"), 8, 15 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiados intentos." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  if (!verifyAdminPassword(String(body.password ?? ""))) {
    return NextResponse.json({ error: "Contraseña incorrecta." }, { status: 401 });
  }
  await createSession("admin", 0, 2);
  return NextResponse.json({ ok: true });
}
