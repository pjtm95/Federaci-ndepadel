"use client";

import Link from "next/link";
import { useMemo, useState } from "react";
import { formatDateRange, money, scopeLabel, statusLabel } from "@/lib/format";
import type { TournamentRow } from "@/lib/types";

export function HomeHub({
  tournaments,
  purses,
}: {
  tournaments: TournamentRow[];
  purses: Record<number, number>;
}) {
  const [filter, setFilter] = useState<"todos" | "nacional" | "internacional">("todos");
  const visible = useMemo(
    () => tournaments.filter((t) => !t.archive && (filter === "todos" || t.scope === filter)),
    [filter, tournaments],
  );
  const archive = useMemo(
    () => tournaments.filter((t) => t.archive && (filter === "todos" || filter === "nacional")),
    [filter, tournaments],
  );
  const international = tournaments.filter((t) => t.scope === "internacional");
  return (
    <>
      <div className="row" style={{ margin: "18px 0" }}>
        {[
          ["todos", "Todos"],
          ["nacional", "Nacionales (HN)"],
          ["internacional", "Internacionales"],
        ].map(([id, label]) => (
          <button key={id} className={`tab ${filter === id ? "active" : ""}`} onClick={() => setFilter(id as typeof filter)}>
            {label}
          </button>
        ))}
      </div>
      <div className="grid grid-3">
        {visible.map((t) => (
          <Link key={t.id} href={`/torneos/${t.slug}`} className="card" style={{ padding: 16 }}>
            <div className="row">
              <span className={`badge ${t.status === "live" ? "live" : "warn"}`}>{statusLabel(t.status)}</span>
              <span className="badge fed">{scopeLabel(t.scope)}</span>
            </div>
            <h3 style={{ marginTop: 10 }}>{t.name}</h3>
            <p className="muted">
              {t.city}, {t.country} · {formatDateRange(t.start_date, t.end_date)}
            </p>
            <strong>{money(purses[t.id] ?? 0, t.currency)}</strong>
          </Link>
        ))}
      </div>
      {archive.length > 0 ? (
        <section style={{ marginTop: 28 }}>
          <div className="kicker">Archivo histórico</div>
          <h2>Torneos, ligas y americanos verificados</h2>
          <p className="muted">Resultados tomados del archivo FNPH. Si el marcador no fue publicado, aparece como resultado por confirmar.</p>
          <div className="grid grid-3" style={{ marginTop: 12 }}>
            {archive.map((t) => (
              <Link key={t.id} href={`/torneos/${t.slug}`} className="card" style={{ padding: 16 }}>
                <div className="row">
                  <span className="badge warn">{statusLabel(t.status)}</span>
                  <span className="badge">{t.city}</span>
                </div>
                <h3 style={{ marginTop: 10 }}>{t.name}</h3>
                <p className="muted">{t.dates_text || formatDateRange(t.start_date, t.end_date)}</p>
                <strong>{(purses[t.id] ?? 0) > 0 ? money(purses[t.id], t.currency) : "Bolsa por confirmar"}</strong>
              </Link>
            ))}
          </div>
        </section>
      ) : null}
      <section style={{ marginTop: 28 }}>
        <div className="kicker">Calendario internacional</div>
        <h2>Centroamérica y región</h2>
        <div className="grid grid-2" style={{ marginTop: 12 }}>
          {international.map((t) => (
            <Link key={t.id} href={`/torneos/${t.slug}`} className="panel" style={{ padding: 16 }}>
              <span className="badge live">{t.country}</span>
              <h3 style={{ marginTop: 8 }}>{t.name}</h3>
              <p className="muted">
                {t.venue} · {formatDateRange(t.start_date, t.end_date)}
              </p>
              {t.federated_required ? <span className="badge fed">Requiere federado FNPH</span> : null}
            </Link>
          ))}
        </div>
      </section>
    </>
  );
}
