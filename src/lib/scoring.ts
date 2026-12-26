export type ScoreInput = {
  set1_p1: number | null;
  set1_p2: number | null;
  set2_p1: number | null;
  set2_p2: number | null;
  tb_p1: number | null;
  tb_p2: number | null;
};

export type EvaluatedScore = {
  winner: 1 | 2;
  sets1: number;
  sets2: number;
  games1: number;
  games2: number;
  superTb: boolean;
  superTbWinner: 1 | 2 | null;
};

function asInt(value: unknown): number | null {
  if (value === null || value === undefined || value === "") return null;
  const n = Number(value);
  if (!Number.isInteger(n) || n < 0 || n > 99) return null;
  return n;
}

export function parseScore(body: Record<string, unknown>): ScoreInput | { error: string } {
  const set1_p1 = asInt(body.set1_p1);
  const set1_p2 = asInt(body.set1_p2);
  const set2_p1 = asInt(body.set2_p1);
  const set2_p2 = asInt(body.set2_p2);
  const tb_p1 = asInt(body.tb_p1);
  const tb_p2 = asInt(body.tb_p2);
  if (set1_p1 === null || set1_p2 === null || set2_p1 === null || set2_p2 === null) {
    return { error: "Ingresa el marcador del set 1 y del set 2." };
  }
  return { set1_p1, set1_p2, set2_p1, set2_p2, tb_p1, tb_p2 };
}

function setWinner(a: number, b: number): 1 | 2 | null {
  if (a === b) return null;
  return a > b ? 1 : 2;
}

export function evaluateScore(score: ScoreInput): EvaluatedScore | { error: string } {
  if (
    score.set1_p1 === null ||
    score.set1_p2 === null ||
    score.set2_p1 === null ||
    score.set2_p2 === null
  ) {
    return { error: "Faltan sets." };
  }
  const w1 = setWinner(score.set1_p1, score.set1_p2);
  const w2 = setWinner(score.set2_p1, score.set2_p2);
  if (!w1 || !w2) return { error: "Cada set necesita un ganador." };

  let sets1 = (w1 === 1 ? 1 : 0) + (w2 === 1 ? 1 : 0);
  let sets2 = (w1 === 2 ? 1 : 0) + (w2 === 2 ? 1 : 0);
  const games1 = score.set1_p1 + score.set2_p1;
  const games2 = score.set1_p2 + score.set2_p2;
  let superTb = false;
  let superTbWinner: 1 | 2 | null = null;

  if (w1 !== w2) {
    if (score.tb_p1 === null || score.tb_p2 === null) {
      return { error: "Si cada pareja ganó un set, ingresa el super tie-break." };
    }
    const w3 = setWinner(score.tb_p1, score.tb_p2);
    if (!w3) return { error: "El super tie-break necesita un ganador." };
    superTb = true;
    superTbWinner = w3;
    if (w3 === 1) sets1 += 1;
    else sets2 += 1;
  }

  return {
    winner: sets1 > sets2 ? 1 : 2,
    sets1,
    sets2,
    games1,
    games2,
    superTb,
    superTbWinner,
  };
}

export function scoreLine(match: {
  set1_p1: number | null;
  set1_p2: number | null;
  set2_p1: number | null;
  set2_p2: number | null;
  tb_p1: number | null;
  tb_p2: number | null;
  side: 1 | 2;
}): string {
  if (match.set1_p1 === null || match.set1_p2 === null) return "";
  const parts = [
    match.side === 1 ? match.set1_p1 : match.set1_p2,
    match.set2_p1 !== null && match.set2_p2 !== null
      ? match.side === 1
        ? match.set2_p1
        : match.set2_p2
      : null,
    match.tb_p1 !== null && match.tb_p2 !== null ? (match.side === 1 ? match.tb_p1 : match.tb_p2) : null,
  ].filter((n) => n !== null);
  return parts.join("  ");
}
