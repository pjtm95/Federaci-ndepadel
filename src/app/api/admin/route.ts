import { NextResponse } from "next/server";
import { adminPasswordConfigured, assertSameOrigin, hashSecret, randomAccessCode } from "@/lib/auth";
import { isAdmin } from "@/lib/current";
import { sql, sqlOne } from "@/lib/db";
import {
  clearMatchScore,
  generateBracket,
  generateGroupMatches,
  generateGroups,
  saveMatchScore,
} from "@/lib/engine";
import { grantFederation, listClubs, revokeFederation, searchPlayers, slugify } from "@/lib/players";
import { listTournaments } from "@/lib/queries";
import { deletePointEntry, listPointEntries, savePointEntry, suggestPointsFromMatches } from "@/lib/ranking";
import { listOrders, listProducts, storeWhatsapp } from "@/lib/store";

export async function GET() {
  if (!(await isAdmin())) return NextResponse.json({ error: "No autorizado." }, { status: 401 });
  const [tournaments, clubs, players, products, orders, whatsapp] = await Promise.all([
    listTournaments(),
    listClubs(),
    sql("select id, email, full_name, phone, city, club_name, category, status, carnet_number, club_id, federated_at from players order by full_name"),
    listProducts(false),
    listOrders(),
    storeWhatsapp(),
  ]);
  const categories = await sql("select * from categories order by tournament_id, sort_order");
  const courts = await sql("select * from courts order by tournament_id, sort_order");
  const sponsors = await sql("select * from sponsors order by tournament_id, sort_order");
  const pairs = await sql("select * from pairs order by id");
  const groups = await sql("select * from groups order by sort_order");
  const matches = await sql("select * from matches order by day_number, scheduled_time, id");
  const pointEntries = await listPointEntries();
  const results = await sql("select * from tournament_results order by tournament_id, sort_order, id");
  return NextResponse.json({
    configured: adminPasswordConfigured(),
    tournaments,
    categories,
    courts,
    sponsors,
    pairs,
    groups,
    matches,
    clubs: clubs.map(({ access_code_hash, ...club }) => ({ ...club, has_code: Boolean(access_code_hash) })),
    players,
    products,
    orders,
    whatsapp,
    pointEntries,
    results,
  });
}

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!(await isAdmin())) return NextResponse.json({ error: "No autorizado." }, { status: 401 });
  const body = await request.json().catch(() => ({}));
  const action = String(body.action ?? "");
  try {
    if (action === "saveScore") await saveMatchScore(Number(body.match_id), body);
    else if (action === "clearScore") await clearMatchScore(Number(body.match_id));
    else if (action === "generateGroups") await generateGroups(Number(body.category_id));
    else if (action === "generateGroupMatches") await generateGroupMatches(Number(body.category_id));
    else if (action === "generateBracket") await generateBracket(Number(body.category_id));
    else if (action === "updatePair") {
      await sql(
        "update pairs set payment_status = $2, group_id = $3, player1_name = $4, player2_name = $5 where id = $1",
        [
          Number(body.id),
          body.payment_status === "pagado" ? "pagado" : "pendiente",
          body.group_id ? Number(body.group_id) : null,
          String(body.player1_name ?? "").trim(),
          String(body.player2_name ?? "").trim(),
        ],
      );
    } else if (action === "deletePair") {
      await sql("delete from pairs where id = $1", [Number(body.id)]);
    } else if (action === "saveTournament") {
      const slug = slugify(String(body.slug || body.name || ""));
      const fields = [
        String(body.name ?? "").trim(),
        slug,
        String(body.city ?? "").trim(),
        String(body.venue ?? "").trim(),
        String(body.start_date ?? ""),
        String(body.end_date ?? ""),
        String(body.status ?? "upcoming"),
        Boolean(body.featured),
        Boolean(body.registration_open),
        String(body.description ?? ""),
        body.scope === "internacional" ? "internacional" : "nacional",
        String(body.country ?? "Honduras").trim() || "Honduras",
        body.currency === "USD" ? "USD" : "HNL",
        safeUrl(String(body.external_url ?? "")),
        Boolean(body.federated_required),
      ];
      if (body.id) {
        await sql(
          `update tournaments set name=$2, slug=$3, city=$4, venue=$5, start_date=$6, end_date=$7, status=$8,
           featured=$9, registration_open=$10, description=$11, scope=$12, country=$13, currency=$14,
           external_url=$15, federated_required=$16 where id=$1`,
          [Number(body.id), ...fields],
        );
      } else {
        const created = await sqlOne<{ id: number }>(
          `insert into tournaments (name, slug, city, venue, start_date, end_date, status, featured, registration_open, description, scope, country, currency, external_url, federated_required)
           values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15) returning id`,
          fields,
        );
        if (created) {
          for (const [name, catSlug, order, accent] of [
            ["Avanzado", "avanzado", 1, "lime"],
            ["Intermedio", "intermedio", 2, "teal"],
            ["Principiante", "principiante", 3, "navy"],
          ] as const) {
            await sql(
              "insert into categories (tournament_id, name, slug, sort_order, max_pairs, prize_first, prize_second, accent) values ($1,$2,$3,$4,16,0,0,$5)",
              [created.id, name, catSlug, order, accent],
            );
          }
          for (let n = 1; n <= 4; n++) {
            await sql("insert into courts (tournament_id, name, sort_order) values ($1,$2,$3)", [
              created.id,
              `Cancha ${n}`,
              n,
            ]);
          }
        }
      }
    } else if (action === "deleteTournament") {
      await sql("delete from tournaments where id = $1", [Number(body.id)]);
    } else if (action === "saveCategory") {
      if (body.id) {
        await sql(
          "update categories set name=$2, prize_first=$3, prize_second=$4, max_pairs=$5 where id=$1",
          [Number(body.id), String(body.name ?? ""), Number(body.prize_first ?? 0), Number(body.prize_second ?? 0), Number(body.max_pairs ?? 16)],
        );
      }
    } else if (action === "saveCourt") {
      if (body.id) await sql("update courts set name=$2 where id=$1", [Number(body.id), String(body.name ?? "")]);
      else await sql("insert into courts (tournament_id, name, sort_order) values ($1,$2,$3)", [Number(body.tournament_id), String(body.name ?? "Cancha"), 99]);
    } else if (action === "deleteCourt") {
      await sql("delete from courts where id = $1", [Number(body.id)]);
    } else if (action === "saveSponsor") {
      if (body.id) {
        await sql("update sponsors set name=$2, tier=$3 where id=$1", [Number(body.id), String(body.name ?? ""), String(body.tier ?? "oficial")]);
      } else {
        await sql("insert into sponsors (tournament_id, name, tier, accent, sort_order) values ($1,$2,$3,'#14b8a6',99)", [
          Number(body.tournament_id),
          String(body.name ?? ""),
          String(body.tier ?? "oficial"),
        ]);
      }
    } else if (action === "deleteSponsor") {
      await sql("delete from sponsors where id = $1", [Number(body.id)]);
    } else if (action === "saveMatchMeta") {
      await sql(
        "update matches set court_id=$2, day_number=$3, scheduled_time=$4, pair1_id=$5, pair2_id=$6 where id=$1",
        [
          Number(body.id),
          body.court_id ? Number(body.court_id) : null,
          Number(body.day_number ?? 1),
          String(body.scheduled_time ?? ""),
          body.pair1_id ? Number(body.pair1_id) : null,
          body.pair2_id ? Number(body.pair2_id) : null,
        ],
      );
    } else if (action === "saveClub") {
      const name = String(body.name ?? "").trim();
      const slug = slugify(String(body.slug || name));
      if (body.id) {
        await sql("update clubs set name=$2, slug=$3, city=$4, affiliated=$5 where id=$1", [
          Number(body.id),
          name,
          slug,
          String(body.city ?? ""),
          Boolean(body.affiliated),
        ]);
      } else {
        await sql("insert into clubs (name, slug, city, affiliated) values ($1,$2,$3,$4)", [
          name,
          slug,
          String(body.city ?? ""),
          body.affiliated !== false,
        ]);
      }
    } else if (action === "deleteClub") {
      await sql("delete from clubs where id = $1", [Number(body.id)]);
    } else if (action === "generateClubCode") {
      const code = randomAccessCode();
      await sql("update clubs set access_code_hash = $2 where id = $1", [Number(body.id), await hashSecret(code)]);
      return NextResponse.json({ ok: true, code });
    } else if (action === "grantFederation") {
      await grantFederation(Number(body.player_id), Number(body.club_id));
    } else if (action === "revokeFederation") {
      await revokeFederation(Number(body.player_id));
    } else if (action === "searchPlayers") {
      return NextResponse.json({ players: await searchPlayers(String(body.q ?? "")) });
    } else if (action === "saveProduct") {
      const image = String(body.image_url ?? "").slice(0, 200000);
      if (body.id) {
        await sql(
          `update products set name=$2, category=$3, description=$4, image_url=$5, price=$6, federated_price=$7, stock=$8, active=$9 where id=$1`,
          [
            Number(body.id),
            String(body.name ?? ""),
            String(body.category ?? "accesorios"),
            String(body.description ?? ""),
            image,
            Number(body.price ?? 0),
            body.federated_price === "" || body.federated_price == null ? null : Number(body.federated_price),
            Number(body.stock ?? 0),
            Boolean(body.active),
          ],
        );
      } else {
        await sql(
          `insert into products (name, slug, category, description, image_url, price, federated_price, stock, active, sort_order)
           values ($1,$2,$3,$4,$5,$6,$7,$8,$9,99)`,
          [
            String(body.name ?? ""),
            slugify(String(body.name ?? "producto")) + "-" + Date.now().toString().slice(-4),
            String(body.category ?? "accesorios"),
            String(body.description ?? ""),
            image || "/tienda/pelotas.svg",
            Number(body.price ?? 0),
            body.federated_price === "" || body.federated_price == null ? null : Number(body.federated_price),
            Number(body.stock ?? 0),
            body.active !== false,
          ],
        );
      }
    } else if (action === "deleteProduct") {
      await sql("delete from products where id = $1", [Number(body.id)]);
    } else if (action === "updateOrder") {
      await sql("update orders set status = $2 where id = $1", [
        Number(body.id),
        body.status === "entregado" ? "entregado" : "pendiente",
      ]);
    } else if (action === "saveResult") {
      const status = body.result_status === "verificado" ? "verificado" : "por_confirmar";
      const fields = [
        Number(body.tournament_id),
        String(body.category ?? "").trim(),
        String(body.round_label ?? "").trim(),
        String(body.place ?? "").trim(),
        String(body.pair_label ?? "").trim(),
        String(body.opponent_label ?? "").trim(),
        String(body.score_text ?? "").trim(),
        status,
        String(body.notes ?? "").trim().slice(0, 400),
      ];
      if (!fields[0] || !fields[4]) throw new Error("Indica el torneo y la pareja o el equipo.");
      if (body.id) {
        await sql(
          `update tournament_results set tournament_id=$2, category=$3, round_label=$4, place=$5, pair_label=$6,
           opponent_label=$7, score_text=$8, result_status=$9, notes=$10 where id=$1`,
          [Number(body.id), ...fields],
        );
      } else {
        await sql(
          `insert into tournament_results (tournament_id, category, round_label, place, pair_label, opponent_label, score_text, result_status, notes, sort_order)
           values ($1,$2,$3,$4,$5,$6,$7,$8,$9,999)`,
          fields,
        );
      }
    } else if (action === "deleteResult") {
      await sql("delete from tournament_results where id = $1", [Number(body.id)]);
    } else if (action === "savePointEntry") {
      await savePointEntry(body);
    } else if (action === "deletePointEntry") {
      await deletePointEntry(Number(body.id));
    } else if (action === "suggestPoints") {
      const created = await suggestPointsFromMatches();
      return NextResponse.json({ ok: true, created });
    } else if (action === "saveWhatsapp") {
      const value = String(body.whatsapp ?? "").trim();
      await sql(
        "insert into app_kv (key, value) values ('store_whatsapp', $1) on conflict (key) do update set value = excluded.value",
        [value],
      );
    } else {
      return NextResponse.json({ error: "Acción no reconocida." }, { status: 400 });
    }
    return NextResponse.json({ ok: true });
  } catch (error) {
    return NextResponse.json({ error: error instanceof Error ? error.message : "No se pudo guardar." }, { status: 400 });
  }
}

function safeUrl(value: string) {
  const trimmed = value.trim();
  if (!trimmed) return "";
  try {
    const url = new URL(trimmed);
    if (url.protocol === "https:" || url.protocol === "http:") return url.toString();
  } catch {
    return "";
  }
  return "";
}
