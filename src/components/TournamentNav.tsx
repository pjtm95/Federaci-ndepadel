import Link from "next/link";

const tabs = [
  ["", "Resumen"],
  ["/calendario", "Calendario"],
  ["/grupos", "Grupos"],
  ["/llaves", "Llaves"],
  ["/inscripciones", "Inscripciones"],
  ["/premios", "Premios"],
  ["/estadisticas", "Estadísticas"],
];

export function TournamentNav({ slug, current }: { slug: string; current: string }) {
  return (
    <div className="row" style={{ margin: "14px 0 18px" }}>
      {tabs.map(([href, label]) => (
        <Link key={href} href={`/torneos/${slug}${href}`} className={`tab ${current === href ? "active" : ""}`}>
          {label}
        </Link>
      ))}
    </div>
  );
}
