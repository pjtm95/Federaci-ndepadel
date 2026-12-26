import { sql, sqlOne } from "./db";
import { asDateString } from "./format";
import type { TournamentRow } from "./types";

export type RankingEntry = {
  player: string;
  category: string;
  points: number;
  titles: number;
  tournaments: number;
  wins: number;
};

export type PointEntry = {
  id: number;
  player_id: number | null;
  player_name: string;
  category: string;
  tournament_id: number | null;
  match_id: number | null;
  partner_name: string;
  opponents: string;
  result: string;
  points_delta: number;
  reason: string;
  source: string;
  created_at: string;
  tournament_name?: string | null;
};

function norm(name: string) {
  return name.trim().replace(/\s+/g, " ");
}

function fold(name: string) {
  return norm(name)
    .normalize("NFD")
    .replace(/\p{Diacritic}/gu, "")
    .toLowerCase();
}

function num(value: unknown) {
  const n = Number(value);
  return Number.isFinite(n) ? n : 0;
}

export async function listPointEntries(playerName?: string, category?: string) {
  const rows = await sql<PointEntry>(
    `select e.*, t.name as tournament_name
     from ranking_point_entries e
     left join tournaments t on t.id = e.tournament_id
     order by e.created_at desc, e.id desc`,
  );
  return rows
    .map((row) => ({ ...row, points_delta: num(row.points_delta) }))
    .filter((row) => {
      if (playerName && fold(row.player_name) !== fold(playerName)) return false;
      if (category && row.category !== category) return false;
      return true;
    });
}

export async function annualRanking(year?: number): Promise<{ year: number; years: number[]; rows: RankingEntry[] }> {
  const tournaments = await sql<TournamentRow>("select * from tournaments");
  const playedYears = tournaments
    .filter((t) => t.status !== "upcoming")
    .map((t) => Number(asDateString(t.start_date).slice(0, 4)))
    .filter((n) => Number.isFinite(n));
  const years = [...new Set(playedYears)].sort((a, b) => b - a);
  const selected = year ?? Math.max(...playedYears, 2026);
  const yearTournamentIds = new Set(
    tournaments
      .filter((t) => Number(asDateString(t.start_date).slice(0, 4)) === selected)
      .map((t) => t.id),
  );

  const entries = await listPointEntries();
  const table = new Map<string, RankingEntry>();
  for (const entry of entries) {
    if (entry.tournament_id && !yearTournamentIds.has(entry.tournament_id)) continue;
    if (!entry.tournament_id) {
      const entryYear = Number(asDateString(entry.created_at).slice(0, 4));
      if (entryYear && entryYear !== selected) continue;
    }
    const key = `${fold(entry.player_name)}|${entry.category.toLowerCase()}`;
    const current = table.get(key) ?? {
      player: norm(entry.player_name),
      category: entry.category,
      points: 0,
      titles: 0,
      tournaments: 0,
      wins: 0,
    };
    current.points += entry.points_delta;
    if (entry.result === "Victoria") current.wins += 1;
    if (norm(entry.player_name).length > current.player.length) current.player = norm(entry.player_name);
    table.set(key, current);
  }

  const tournamentSets = new Map<string, Set<number>>();
  for (const entry of entries) {
    if (!entry.tournament_id || !yearTournamentIds.has(entry.tournament_id)) continue;
    const key = `${fold(entry.player_name)}|${entry.category.toLowerCase()}`;
    const set = tournamentSets.get(key) ?? new Set<number>();
    set.add(entry.tournament_id);
    tournamentSets.set(key, set);
  }
  for (const [key, row] of table) {
    row.tournaments = tournamentSets.get(key)?.size ?? 0;
  }

  const rows = [...table.values()].sort(
    (a, b) => b.points - a.points || b.wins - a.wins || a.player.localeCompare(b.player, "es"),
  );
  return { year: selected, years, rows };
}

export async function savePointEntry(body: Record<string, unknown>) {
  const player_name = norm(String(body.player_name ?? ""));
  const category = String(body.category ?? "").trim();
  const points_delta = Number(body.points_delta);
  const result = ["Victoria", "Derrota", "Ajuste"].includes(String(body.result))
    ? String(body.result)
    : "Ajuste";
  if (player_name.length < 3) throw new Error("Escribe el nombre del jugador.");
  if (!category) throw new Error("Indica la categoría.");
  if (!Number.isFinite(points_delta)) throw new Error("Los puntos deben ser un número, positivo o negativo.");
  const player = await sqlOne<{ id: number }>("select id from players where lower(full_name) = lower($1)", [
    player_name,
  ]);
  const values = [
    player?.id ?? null,
    player_name,
    category,
    body.tournament_id ? Number(body.tournament_id) : null,
    body.match_id ? Number(body.match_id) : null,
    String(body.partner_name ?? "").trim(),
    String(body.opponents ?? "").trim(),
    result,
    points_delta,
    String(body.reason ?? "").trim().slice(0, 400),
    body.source === "suggested" ? "suggested" : "manual",
  ];
  if (body.id) {
    await sql(
      `update ranking_point_entries set
        player_id=$2, player_name=$3, category=$4, tournament_id=$5, match_id=$6,
        partner_name=$7, opponents=$8, result=$9, points_delta=$10, reason=$11,
        source='manual', updated_at=now()
       where id=$1`,
      [Number(body.id), ...values.slice(0, 10)],
    );
    return;
  }
  await sql(
    `insert into ranking_point_entries (
      player_id, player_name, category, tournament_id, match_id, partner_name, opponents, result, points_delta, reason, source
    ) values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11)`,
    values,
  );
}

export async function deletePointEntry(id: number) {
  await sql("delete from ranking_point_entries where id = $1", [id]);
}

export async function suggestPointsFromMatches() {
  const matches = await sql<{
    id: number;
    tournament_id: number;
    category_id: number;
    pair1_id: number | null;
    pair2_id: number | null;
    winner_pair_id: number | null;
    phase: string;
    round_label: string;
    status: string;
  }>("select * from matches where status = 'completed'");
  const pairs = await sql<{
    id: number;
    player1_name: string;
    player2_name: string;
  }>("select id, player1_name, player2_name from pairs");
  const categories = await sql<{ id: number; name: string }>("select id, name from categories");
  const tournaments = await sql<{ id: number; name: string }>("select id, name from tournaments");
  const existing = await sql<{ match_id: number; player_name: string }>(
    "select match_id, player_name from ranking_point_entries where match_id is not null",
  );
  const taken = new Set(existing.map((row) => `${row.match_id}|${row.player_name.toLowerCase()}`));
  const pairById = new Map(pairs.map((p) => [p.id, p]));
  const catById = new Map(categories.map((c) => [c.id, c.name]));
  const tournamentById = new Map(tournaments.map((t) => [t.id, t.name]));
  let created = 0;
  for (const match of matches) {
    const p1 = match.pair1_id ? pairById.get(match.pair1_id) : null;
    const p2 = match.pair2_id ? pairById.get(match.pair2_id) : null;
    if (!p1 || !p2 || !match.winner_pair_id) continue;
    const category = catById.get(match.category_id) ?? "General";
    for (const side of [
      { pair: p1, other: p2 },
      { pair: p2, other: p1 },
    ]) {
      const won = match.winner_pair_id === side.pair.id;
      const points = (won ? 20 : 5) + (match.phase === "final" ? (won ? 100 : 40) : match.phase === "sf" ? 15 : match.phase === "qf" ? 10 : 0);
      for (const [player, partner] of [
        [side.pair.player1_name, side.pair.player2_name],
        [side.pair.player2_name, side.pair.player1_name],
      ]) {
        const key = `${match.id}|${player.toLowerCase()}`;
        if (taken.has(key)) continue;
        await savePointEntry({
          player_name: player,
          category,
          tournament_id: match.tournament_id,
          match_id: match.id,
          partner_name: partner,
          opponents: `${side.other.player1_name} / ${side.other.player2_name}`,
          result: won ? "Victoria" : "Derrota",
          points_delta: points,
          reason: `Sugerido · ${match.round_label || match.phase} · ${tournamentById.get(match.tournament_id) ?? ""}`,
          source: "suggested",
        });
        taken.add(key);
        created += 1;
      }
    }
  }
  return created;
}
