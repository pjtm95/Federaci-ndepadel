import { evaluateScore } from "./scoring";
import type { MatchRow, PairRow } from "./types";

export type StandingRow = {
  pairId: number;
  name: string;
  player1: string;
  player2: string;
  pj: number;
  pg: number;
  pp: number;
  setsWon: number;
  setsLost: number;
  gamesWon: number;
  gamesLost: number;
  gameDiff: number;
  pts: number;
  pos: number;
  qualified: boolean;
};

export function pairLabel(pair: Pick<PairRow, "player1_name" | "player2_name">): string {
  return `${pair.player1_name} / ${pair.player2_name}`;
}

export function computeStandings(pairs: PairRow[], matches: MatchRow[], qualifyCount = 2): StandingRow[] {
  const rows = new Map<number, StandingRow>();
  for (const pair of pairs) {
    rows.set(pair.id, {
      pairId: pair.id,
      name: pairLabel(pair),
      player1: pair.player1_name,
      player2: pair.player2_name,
      pj: 0,
      pg: 0,
      pp: 0,
      setsWon: 0,
      setsLost: 0,
      gamesWon: 0,
      gamesLost: 0,
      gameDiff: 0,
      pts: 0,
      pos: 0,
      qualified: false,
    });
  }

  for (const match of matches) {
    if (match.status !== "completed" || !match.pair1_id || !match.pair2_id) continue;
    const a = rows.get(match.pair1_id);
    const b = rows.get(match.pair2_id);
    if (!a || !b) continue;
    const evaluated = evaluateScore(match);
    if ("error" in evaluated) continue;
    a.pj += 1;
    b.pj += 1;
    a.setsWon += evaluated.sets1;
    a.setsLost += evaluated.sets2;
    b.setsWon += evaluated.sets2;
    b.setsLost += evaluated.sets1;
    a.gamesWon += evaluated.games1;
    a.gamesLost += evaluated.games2;
    b.gamesWon += evaluated.games2;
    b.gamesLost += evaluated.games1;
    if (evaluated.winner === 1) {
      a.pg += 1;
      b.pp += 1;
      a.pts += 3;
    } else {
      b.pg += 1;
      a.pp += 1;
      b.pts += 3;
    }
  }

  const list = [...rows.values()].map((row) => ({
    ...row,
    gameDiff: row.gamesWon - row.gamesLost,
  }));
  list.sort(
    (x, y) =>
      y.pts - x.pts ||
      y.pg - x.pg ||
      y.setsWon - y.setsLost - (x.setsWon - x.setsLost) ||
      y.gameDiff - x.gameDiff ||
      x.name.localeCompare(y.name, "es"),
  );
  return list.map((row, index) => ({
    ...row,
    pos: index + 1,
    qualified: index < qualifyCount,
  }));
}
