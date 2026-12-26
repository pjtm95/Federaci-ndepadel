import { NextResponse } from "next/server";
import { assertSameOrigin, clientKey, rateLimit } from "@/lib/auth";
import { currentPlayer } from "@/lib/current";
import { sql, sqlOne } from "@/lib/db";
import { federatedNameMap } from "@/lib/players";
import { getTournamentBySlug } from "@/lib/queries";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!rateLimit(clientKey(request, "inscripcion"), 10, 60 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiadas inscripciones desde este dispositivo." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  const slug = String(body.slug ?? "");
  const tournament = await getTournamentBySlug(slug);
  if (!tournament) return NextResponse.json({ error: "Torneo no encontrado." }, { status: 404 });
  if (!tournament.registration_open) {
    return NextResponse.json({ error: "Las inscripciones de este torneo están cerradas." }, { status: 400 });
  }
  const player1 = String(body.player1_name ?? "").trim();
  const player2 = String(body.player2_name ?? "").trim();
  const phone = String(body.phone ?? "").trim();
  const club = String(body.club ?? "").trim();
  const city = String(body.city ?? "").trim();
  const notes = String(body.notes ?? "").trim().slice(0, 400);
  const categoryId = Number(body.category_id);
  if (player1.length < 3 || player2.length < 3) {
    return NextResponse.json({ error: "Escribe el nombre de ambos jugadores." }, { status: 400 });
  }
  if (phone.length < 8) return NextResponse.json({ error: "WhatsApp/teléfono no válido." }, { status: 400 });
  const category = await sqlOne<{ id: number; max_pairs: number }>(
    "select id, max_pairs from categories where id = $1 and tournament_id = $2",
    [categoryId, tournament.id],
  );
  if (!category) return NextResponse.json({ error: "Categoría no válida." }, { status: 400 });
  const count = await sqlOne<{ n: string }>("select count(*)::text as n from pairs where category_id = $1", [
    category.id,
  ]);
  if (Number(count?.n ?? 0) >= category.max_pairs) {
    return NextResponse.json({ error: "No quedan cupos en esta categoría." }, { status: 400 });
  }
  const account = await currentPlayer();
  if (tournament.federated_required) {
    const fed = await federatedNameMap();
    const p1Fed = account?.status === "federado" && account.full_name === player1 ? true : fed.has(normalize(player1));
    const p2Fed = fed.has(normalize(player2));
    if (!p1Fed || !p2Fed) {
      return NextResponse.json(
        { error: "Este torneo requiere que ambos jugadores sean Jugador Federado FNPH." },
        { status: 400 },
      );
    }
  }
  await sql(
    `insert into pairs (
      tournament_id, category_id, player1_name, player2_name, phone, club, city, notes, payment_status, player1_account_id
    ) values ($1,$2,$3,$4,$5,$6,$7,$8,'pendiente',$9)`,
    [tournament.id, category.id, player1, player2, phone, club, city, notes, account?.id ?? null],
  );
  return NextResponse.json({ ok: true });
}

function normalize(name: string) {
  return name
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .trim()
    .replace(/\s+/g, " ")
    .toLowerCase();
}
