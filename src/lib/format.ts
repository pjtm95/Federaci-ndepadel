export function lempiras(amount: number): string {
  return money(amount, "HNL");
}

export function money(amount: number, currency = "HNL"): string {
  const formatted = amount.toLocaleString(currency === "USD" ? "en-US" : "es-HN");
  return currency === "USD" ? `$ ${formatted}` : `L ${formatted}`;
}

export function scopeLabel(scope: string): string {
  return scope === "internacional" ? "Internacional" : "Nacional";
}

export function pairName(player1: string, player2: string): string {
  return `${shortName(player1)} / ${shortName(player2)}`;
}

export function shortName(full: string): string {
  const parts = full.trim().split(/\s+/);
  if (parts.length === 1) return parts[0];
  return `${parts[0]} ${parts[parts.length - 1]}`;
}

export function formatDateRange(start: string, end: string): string {
  const s = parseDate(start);
  const e = parseDate(end);
  const months = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];
  if (s.month === e.month && s.year === e.year) {
    return `${s.day}–${e.day} ${months[s.month]} ${s.year}`;
  }
  return `${s.day} ${months[s.month]} – ${e.day} ${months[e.month]} ${e.year}`;
}

export function dayLabel(start: string, dayNumber: number): string {
  const s = parseDate(start);
  const date = new Date(Date.UTC(s.year, s.month, s.day + dayNumber - 1));
  const weekdays = ["Dom", "Lun", "Mar", "Mié", "Jue", "Vie", "Sáb"];
  const months = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];
  return `${weekdays[date.getUTCDay()]} ${date.getUTCDate()} ${months[date.getUTCMonth()]}`;
}

export function asDateString(value: unknown): string {
  if (value instanceof Date) return value.toISOString().slice(0, 10);
  return String(value ?? "").slice(0, 10);
}

function parseDate(value: string) {
  const [year, month, day] = asDateString(value).split("-").map(Number);
  return { year, month: month - 1, day };
}

export function statusLabel(status: string): string {
  if (status === "live") return "En juego";
  if (status === "completed") return "Finalizado";
  if (status === "upcoming") return "Próximo";
  if (status === "postponed") return "Reprogramado";
  return status;
}

export function placeLabel(place: string): string {
  if (place === "campeon") return "Campeón";
  if (place === "subcampeon") return "Subcampeón";
  if (place === "tercero") return "3er lugar";
  if (place === "finalistas") return "Finalistas";
  return place;
}

export function phaseLabel(phase: string, roundLabel?: string): string {
  if (roundLabel) return roundLabel;
  if (phase === "qf") return "Cuartos de final";
  if (phase === "sf") return "Semifinal";
  if (phase === "final") return "Final";
  if (phase === "third") return "3er lugar";
  return "Grupos";
}
