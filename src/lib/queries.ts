import { sql, sqlOne } from "./db";
import { asDateString } from "./format";
import type {
  CategoryRow,
  CourtRow,
  GroupRow,
  MatchRow,
  PairRow,
  SponsorRow,
  TournamentBundle,
  TournamentLinkRow,
  TournamentResultRow,
  TournamentRow,
} from "./types";

function mapTournament(row: TournamentRow): TournamentRow {
  return {
    ...row,
    start_date: asDateString(row.start_date),
    end_date: asDateString(row.end_date),
    featured: Boolean(row.featured),
    registration_open: Boolean(row.registration_open),
    scope: row.scope || "nacional",
    country: row.country || "Honduras",
    currency: row.currency || "HNL",
    external_url: row.external_url || "",
    federated_required: Boolean(row.federated_required),
    dates_text: row.dates_text || "",
    prize_notes: row.prize_notes || "",
    prize_purse_cash: row.prize_purse_cash == null ? null : Number(row.prize_purse_cash),
    format_text: row.format_text || "",
    organizer: row.organizer || "",
    archive: Boolean(row.archive),
  };
}

export async function listTournaments(): Promise<TournamentRow[]> {
  const rows = await sql<TournamentRow>(
    "select * from tournaments order by start_date desc, id desc",
  );
  return rows.map(mapTournament);
}

export async function getTournamentBySlug(slug: string): Promise<TournamentRow | null> {
  const row = await sqlOne<TournamentRow>("select * from tournaments where slug = $1", [slug]);
  return row ? mapTournament(row) : null;
}

export async function getFeaturedTournament(): Promise<TournamentRow | null> {
  const row = await sqlOne<TournamentRow>(
    "select * from tournaments where featured = true order by start_date desc limit 1",
  );
  if (row) return mapTournament(row);
  const fallback = await sqlOne<TournamentRow>(
    "select * from tournaments order by start_date desc limit 1",
  );
  return fallback ? mapTournament(fallback) : null;
}

export async function getBundle(slug: string): Promise<TournamentBundle | null> {
  const tournament = await getTournamentBySlug(slug);
  if (!tournament) return null;
  const [categories, courts, sponsors, groups, pairs, matches, links, results] = await Promise.all([
    sql<CategoryRow>("select * from categories where tournament_id = $1 order by sort_order, id", [
      tournament.id,
    ]),
    sql<CourtRow>("select * from courts where tournament_id = $1 order by sort_order, id", [
      tournament.id,
    ]),
    sql<SponsorRow>("select * from sponsors where tournament_id = $1 order by sort_order, id", [
      tournament.id,
    ]),
    sql<GroupRow>("select * from groups where tournament_id = $1 order by sort_order, id", [
      tournament.id,
    ]),
    sql<PairRow>("select * from pairs where tournament_id = $1 order by id", [tournament.id]),
    sql<MatchRow>(
      "select * from matches where tournament_id = $1 order by day_number, scheduled_time, court_id, id",
      [tournament.id],
    ),
    sql<TournamentLinkRow>("select * from tournament_links where tournament_id = $1 order by sort_order, id", [
      tournament.id,
    ]),
    sql<TournamentResultRow>(
      "select * from tournament_results where tournament_id = $1 order by sort_order, id",
      [tournament.id],
    ),
  ]);
  return {
    tournament,
    categories,
    courts,
    sponsors,
    groups,
    pairs,
    matches,
    links,
    results: results.map((row) => ({
      ...row,
      match_date: row.match_date ? asDateString(row.match_date) : null,
    })),
  };
}

export async function prizeByTournament(): Promise<Record<number, number>> {
  const rows = await sql<{ id: number; prize_purse_cash: number | null; category_total: number }>(
    `select t.id, t.prize_purse_cash,
            coalesce(sum(c.prize_first + c.prize_second), 0) as category_total
     from tournaments t
     left join categories c on c.tournament_id = t.id
     group by t.id`,
  );
  const purses: Record<number, number> = {};
  for (const row of rows) {
    const cash = row.prize_purse_cash == null ? 0 : Number(row.prize_purse_cash);
    purses[row.id] = cash > 0 ? cash : Number(row.category_total);
  }
  return purses;
}

export async function getBundleById(id: number): Promise<TournamentBundle | null> {
  const row = await sqlOne<TournamentRow>("select * from tournaments where id = $1", [id]);
  if (!row) return null;
  return getBundle(row.slug);
}

export function prizeTotal(categories: CategoryRow[], purseCash?: number | null): number {
  if (purseCash && purseCash > 0) return purseCash;
  return categories.reduce((sum, c) => sum + c.prize_first + c.prize_second, 0);
}

export function publicPairs(pairs: PairRow[]) {
  return pairs.map((pair) => ({
    id: pair.id,
    tournament_id: pair.tournament_id,
    category_id: pair.category_id,
    player1_name: pair.player1_name,
    player2_name: pair.player2_name,
    club: pair.club,
    city: pair.city,
    payment_status: pair.payment_status,
    group_id: pair.group_id,
    seed: pair.seed,
  }));
}
