import { evaluateScore } from "./scoring";
import { pairLabel } from "./standings";
import type { MatchRow, PairRow } from "./types";

export type PairStats = {
  pairId: number;
  name: string;
  played: number;
  wins: number;
  losses: number;
  winRate: number;
  gamesWon: number;
  gamesLost: number;
  gameDiff: number;
  superTbPlayed: number;
  superTbWon: number;
  undefeated: boolean;
};

export function tournamentStats(pairs: PairRow[], matches: MatchRow[]): PairStats[] {
  const map = new Map<number, PairStats>();
  for (const pair of pairs) {
    map.set(pair.id, {
      pairId: pair.id,
      name: pairLabel(pair),
      played: 0,
      wins: 0,
      losses: 0,
      winRate: 0,
      gamesWon: 0,
      gamesLost: 0,
      gameDiff: 0,
      superTbPlayed: 0,
      superTbWon: 0,
      undefeated: false,
    });
  }
  for (const match of matches) {
    if (match.status !== "completed" || !match.pair1_id || !match.pair2_id) continue;
    const evaluated = evaluateScore(match);
    if ("error" in evaluated) continue;
    const a = map.get(match.pair1_id);
    const b = map.get(match.pair2_id);
    if (!a || !b) continue;
    a.played += 1;
    b.played += 1;
    a.gamesWon += evaluated.games1;
    a.gamesLost += evaluated.games2;
    b.gamesWon += evaluated.games2;
    b.gamesLost += evaluated.games1;
    if (evaluated.winner === 1) {
      a.wins += 1;
      b.losses += 1;
    } else {
      b.wins += 1;
      a.losses += 1;
    }
    if (evaluated.superTb) {
      a.superTbPlayed += 1;
      b.superTbPlayed += 1;
      if (evaluated.superTbWinner === 1) a.superTbWon += 1;
      else b.superTbWon += 1;
    }
  }
  return [...map.values()]
    .map((row) => ({
      ...row,
      gameDiff: row.gamesWon - row.gamesLost,
      winRate: row.played ? Math.round((row.wins / row.played) * 100) : 0,
      undefeated: row.played > 0 && row.losses === 0,
    }))
    .sort((a, b) => b.winRate - a.winRate || b.gameDiff - a.gameDiff || b.wins - a.wins);
}
