import { placeLabel } from "@/lib/format";
import type { TournamentResultRow } from "@/lib/types";

export function ResultsBoard({ results }: { results: TournamentResultRow[] }) {
  if (results.length === 0) {
    return <p className="notice">Resultado por confirmar. Este archivo no tiene marcadores ni podio publicados.</p>;
  }
  const categories = [...new Set(results.map((row) => row.category || "General"))];
  return (
    <div className="grid" style={{ gap: 16 }}>
      {categories.map((category) => (
        <section key={category} className="card" style={{ padding: 16 }}>
          <h2>{category}</h2>
          <div className="grid" style={{ marginTop: 10 }}>
            {results
              .filter((row) => (row.category || "General") === category)
              .map((row) => (
                <article key={row.id} className="person">
                  <div className="row" style={{ justifyContent: "space-between" }}>
                    <strong>{row.place ? placeLabel(row.place) : row.round_label || "Partido"}</strong>
                    <span className={`badge ${row.result_status === "verificado" ? "fed" : "warn"}`}>
                      {row.result_status === "verificado" ? "Verificado" : "Resultado por confirmar"}
                    </span>
                  </div>
                  <div>
                    {row.pair_label}
                    {row.opponent_label ? ` vs ${row.opponent_label}` : ""}
                  </div>
                  <div className="score">
                    {row.score_text ? row.score_text : "Resultado por confirmar"}
                  </div>
                  <div className="muted">
                    {[row.round_label, row.match_date, row.court].filter(Boolean).join(" · ")}
                  </div>
                  {row.notes ? <div className="muted">{row.notes}</div> : null}
                </article>
              ))}
          </div>
        </section>
      ))}
    </div>
  );
}
