export function FederadoBadge({ show }: { show: boolean }) {
  if (!show) return null;
  return <span className="badge fed">Federado</span>;
}
