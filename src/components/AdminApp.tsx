"use client";

import { useEffect, useMemo, useRef, useState } from "react";
import { money } from "@/lib/format";

type AnyRow = Record<string, unknown>;

export function AdminLogin({ locked }: { locked: boolean }) {
  const [error, setError] = useState("");
  async function submit(formData: FormData) {
    const res = await fetch("/api/admin/login", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ password: formData.get("password") }),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo entrar.");
    else window.location.reload();
  }
  if (locked) {
    return <p className="notice">El panel está bloqueado hasta configurar FNPH_ADMIN_PASSWORD.</p>;
  }
  return (
    <form className="card form" style={{ padding: 16 }} action={submit}>
      <label>Contraseña de administración<input name="password" type="password" required /></label>
      {error ? <p className="error">{error}</p> : null}
      <button className="btn">Entrar</button>
    </form>
  );
}

export function AdminApp() {
  const [tab, setTab] = useState("marcador");
  const [data, setData] = useState<AnyRow | null>(null);
  const [error, setError] = useState("");
  const [scoreMatch, setScoreMatch] = useState<AnyRow | null>(null);
  const [clubCode, setClubCode] = useState("");

  async function load() {
    const res = await fetch("/api/admin");
    if (!res.ok) return;
    setData(await res.json());
  }
  useEffect(() => {
    load();
  }, []);

  async function act(payload: AnyRow): Promise<void> {
    setError("");
    const res = await fetch("/api/admin", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify(payload),
    });
    const json = await res.json();
    if (!res.ok) setError(json.error || "No se pudo guardar.");
    else {
      if (json.code) setClubCode(String(json.code));
      await load();
    }
  }

  const tournaments = (data?.tournaments as AnyRow[]) ?? [];
  const [tournamentId, setTournamentId] = useState<number | null>(null);
  const preferred = tournaments.find((t) => t.featured) ?? tournaments.find((t) => t.status === "live") ?? tournaments[0];
  const activeId = tournamentId ?? Number(preferred?.id ?? 0);
  const matches = useMemo(
    () => ((data?.matches as AnyRow[]) ?? []).filter((m) => Number(m.tournament_id) === activeId),
    [data, activeId],
  );
  const pairs = ((data?.pairs as AnyRow[]) ?? []).filter((p) => Number(p.tournament_id) === activeId);
  const categories = ((data?.categories as AnyRow[]) ?? []).filter((c) => Number(c.tournament_id) === activeId);

  if (!data) return <p className="muted">Cargando panel…</p>;

  return (
    <div className="grid">
      <div className="row">
        {["marcador", "torneos", "parejas", "resultados", "puntos", "clubes", "tienda", "pedidos"].map((id) => (
          <button key={id} className={`tab ${tab === id ? "active" : ""}`} onClick={() => setTab(id)}>
            {id}
          </button>
        ))}
        <button
          className="btn secondary"
          onClick={async () => {
            await fetch("/api/admin/logout", { method: "POST" });
            window.location.reload();
          }}
        >
          Salir
        </button>
      </div>
      {error ? <p className="error">{error}</p> : null}
      <label>
        Torneo
        <select value={activeId} onChange={(e) => setTournamentId(Number(e.target.value))}>
          {tournaments.map((t) => (
            <option key={String(t.id)} value={Number(t.id)}>{String(t.name)}</option>
          ))}
        </select>
      </label>

      {tab === "marcador" ? (
        <div className="grid">
          {matches.map((match) => {
            const p1 = pairs.find((p) => Number(p.id) === Number(match.pair1_id));
            const p2 = pairs.find((p) => Number(p.id) === Number(match.pair2_id));
            const selected = Number(scoreMatch?.id) === Number(match.id);
            return (
              <div key={String(match.id)} className="grid">
                <button className="match" style={{ textAlign: "left" }} onClick={() => setScoreMatch(match)}>
                  <div className="muted">Día {String(match.day_number)} · {String(match.scheduled_time)} · {String(match.round_label)}</div>
                  <strong>{p1 ? `${p1.player1_name} / ${p1.player2_name}` : String(match.pair1_label || "Por definir")}</strong>
                  <div>{p2 ? `${p2.player1_name} / ${p2.player2_name}` : String(match.pair2_label || "Por definir")}</div>
                  <div className="score">
                    {match.set1_p1 != null ? `${match.set1_p1}-${match.set1_p2}  ${match.set2_p1}-${match.set2_p2}${match.tb_p1 != null ? `  ${match.tb_p1}-${match.tb_p2}` : ""}` : "Tocar para anotar"}
                  </div>
                </button>
                {selected && scoreMatch ? (
                  <ScoreSheet
                    match={scoreMatch}
                    pairs={pairs}
                    onClose={() => setScoreMatch(null)}
                    onSave={async (payload) => {
                      await act({ action: "saveScore", match_id: scoreMatch.id, ...payload });
                      setScoreMatch(null);
                    }}
                  />
                ) : null}
              </div>
            );
          })}
        </div>
      ) : null}

      {tab === "torneos" ? <TournamentAdmin data={data} act={act} /> : null}
      {tab === "parejas" ? (
        <div className="grid">
          {categories.map((category) => (
            <div key={String(category.id)} className="row">
              <button className="btn secondary" onClick={() => act({ action: "generateGroups", category_id: category.id })}>Grupos {String(category.name)}</button>
              <button className="btn secondary" onClick={() => act({ action: "generateGroupMatches", category_id: category.id })}>Partidos</button>
              <button className="btn secondary" onClick={() => act({ action: "generateBracket", category_id: category.id })}>Llaves</button>
            </div>
          ))}
          {pairs.map((pair) => (
            <article key={String(pair.id)} className="person">
              <strong>{String(pair.player1_name)} / {String(pair.player2_name)}</strong>
              <div className="muted">{String(pair.payment_status)} · {String(pair.phone)}</div>
              <div className="row">
                <button className="btn" onClick={() => act({ action: "updatePair", ...pair, payment_status: "pagado" })}>Pagado</button>
                <button className="btn secondary" onClick={() => act({ action: "updatePair", ...pair, payment_status: "pendiente" })}>Pendiente</button>
                <button className="btn danger" onClick={() => act({ action: "deletePair", id: pair.id })}>Quitar</button>
              </div>
              <label>
                Grupo
                <select
                  defaultValue={String(pair.group_id ?? "")}
                  onChange={(e) => act({ action: "updatePair", ...pair, group_id: e.target.value })}
                >
                  <option value="">Sin grupo</option>
                  {((data.groups as AnyRow[]) ?? [])
                    .filter((g) => Number(g.category_id) === Number(pair.category_id))
                    .map((g) => (
                      <option key={String(g.id)} value={String(g.id)}>{String(g.name)}</option>
                    ))}
                </select>
              </label>
            </article>
          ))}
        </div>
      ) : null}
      {tab === "resultados" ? <ResultsAdmin data={data} act={act} tournamentId={activeId} /> : null}
      {tab === "puntos" ? <PointsAdmin data={data} act={act} /> : null}
      {tab === "clubes" ? <ClubAdmin data={data} act={act} clubCode={clubCode} /> : null}
      {tab === "tienda" ? <StoreAdmin data={data} act={act} /> : null}
      {tab === "pedidos" ? (
        <div className="grid">
          {((data.orders as AnyRow[]) ?? []).map((order) => (
            <article key={String(order.id)} className="person">
              <strong>#{String(order.id)} · {String(order.customer_name)}</strong>
              <div className="muted">{String(order.whatsapp)} · {String(order.payment_method)} · {money(Number(order.total))}</div>
              <div>{String(order.status)}</div>
              <button className="btn" onClick={() => act({ action: "updateOrder", id: order.id, status: order.status === "entregado" ? "pendiente" : "entregado" })}>
                Marcar {order.status === "entregado" ? "pendiente" : "entregado"}
              </button>
            </article>
          ))}
        </div>
      ) : null}

    </div>
  );
}

function ScoreSheet({
  match,
  pairs,
  onClose,
  onSave,
}: {
  match: AnyRow;
  pairs: AnyRow[];
  onClose: () => void;
  onSave: (payload: AnyRow) => void;
}) {
  const pair1 = pairs.find((pair) => Number(pair.id) === Number(match.pair1_id));
  const pair2 = pairs.find((pair) => Number(pair.id) === Number(match.pair2_id));
  const name1 = pair1 ? `${pair1.player1_name} / ${pair1.player2_name}` : String(match.pair1_label || "Pareja 1");
  const name2 = pair2 ? `${pair2.player1_name} / ${pair2.player2_name}` : String(match.pair2_label || "Pareja 2");
  const sheetRef = useRef<HTMLFormElement>(null);
  useEffect(() => {
    sheetRef.current?.scrollIntoView({ block: "nearest", behavior: "smooth" });
  }, [match.id]);
  return (
    <form
      ref={sheetRef}
      className="card form score-sheet"
      style={{ padding: 16 }}
      action={(form) =>
        onSave({
          set1_p1: form.get("set1_p1"),
          set1_p2: form.get("set1_p2"),
          set2_p1: form.get("set2_p1"),
          set2_p2: form.get("set2_p2"),
          tb_p1: form.get("tb_p1"),
          tb_p2: form.get("tb_p2"),
        })
      }
    >
      <strong>Marcador rápido</strong>
      <div>{name1}</div>
      <div className="muted">vs {name2}</div>
      <div className="score-grid">
        <span></span>
        <span className="muted">Pareja 1</span>
        <span className="muted">Pareja 2</span>
        <span>Set 1</span>
        <input name="set1_p1" type="number" inputMode="numeric" aria-label={`Set 1, ${name1}`} defaultValue={String(match.set1_p1 ?? "")} />
        <input name="set1_p2" type="number" inputMode="numeric" aria-label={`Set 1, ${name2}`} defaultValue={String(match.set1_p2 ?? "")} />
        <span>Set 2</span>
        <input name="set2_p1" type="number" inputMode="numeric" aria-label={`Set 2, ${name1}`} defaultValue={String(match.set2_p1 ?? "")} />
        <input name="set2_p2" type="number" inputMode="numeric" aria-label={`Set 2, ${name2}`} defaultValue={String(match.set2_p2 ?? "")} />
        <span>STB</span>
        <input name="tb_p1" type="number" inputMode="numeric" aria-label={`Super tie-break, ${name1}`} defaultValue={String(match.tb_p1 ?? "")} />
        <input name="tb_p2" type="number" inputMode="numeric" aria-label={`Super tie-break, ${name2}`} defaultValue={String(match.tb_p2 ?? "")} />
      </div>
      <div className="row">
        <button className="btn" type="submit">Guardar</button>
        <button className="btn secondary" type="button" onClick={onClose}>Cerrar</button>
      </div>
    </form>
  );
}

function TournamentAdmin({ data, act }: { data: AnyRow; act: (payload: AnyRow) => Promise<void> }) {
  const tournaments = (data.tournaments as AnyRow[]) ?? [];
  return (
    <div className="grid">
      <form
        className="card form"
        style={{ padding: 16 }}
        action={(form) =>
          act({
            action: "saveTournament",
            name: form.get("name"),
            city: form.get("city"),
            venue: form.get("venue"),
            start_date: form.get("start_date"),
            end_date: form.get("end_date"),
            status: form.get("status"),
            scope: form.get("scope"),
            country: form.get("country"),
            currency: form.get("currency"),
            external_url: form.get("external_url"),
            description: form.get("description"),
            registration_open: form.get("registration_open") === "on",
            featured: form.get("featured") === "on",
            federated_required: form.get("federated_required") === "on",
          })
        }
      >
        <strong>Nuevo torneo</strong>
        <input name="name" placeholder="Nombre" required />
        <input name="city" placeholder="Ciudad" required />
        <input name="venue" placeholder="Sede" required />
        <input name="country" placeholder="País" defaultValue="Honduras" />
        <select name="scope" defaultValue="nacional"><option value="nacional">Nacional</option><option value="internacional">Internacional</option></select>
        <select name="currency" defaultValue="HNL"><option value="HNL">Lempiras (L)</option><option value="USD">Dólares ($)</option></select>
        <input name="start_date" type="date" required />
        <input name="end_date" type="date" required />
        <select name="status" defaultValue="upcoming"><option value="upcoming">Próximo</option><option value="live">En juego</option><option value="completed">Finalizado</option></select>
        <input name="external_url" placeholder="URL externa" />
        <textarea name="description" placeholder="Descripción" />
        <label><input name="registration_open" type="checkbox" /> Inscripciones abiertas</label>
        <label><input name="featured" type="checkbox" /> Destacado</label>
        <label><input name="federated_required" type="checkbox" /> Requiere federado</label>
        <button className="btn">Crear torneo</button>
      </form>
      {tournaments.map((t) => (
        <article key={String(t.id)} className="card form" style={{ padding: 16 }}>
        <form
          className="form"
          action={(form) =>
            act({
              action: "saveTournament",
              id: t.id,
              name: form.get("name"),
              slug: t.slug,
              city: form.get("city"),
              venue: form.get("venue"),
              start_date: form.get("start_date"),
              end_date: form.get("end_date"),
              status: form.get("status"),
              scope: form.get("scope"),
              country: form.get("country"),
              currency: form.get("currency"),
              external_url: form.get("external_url"),
              description: form.get("description"),
              registration_open: form.get("registration_open") === "on",
              featured: form.get("featured") === "on",
              federated_required: form.get("federated_required") === "on",
            })
          }
        >
          <input name="name" defaultValue={String(t.name)} />
          <input name="city" defaultValue={String(t.city)} />
          <input name="venue" defaultValue={String(t.venue)} />
          <input name="country" defaultValue={String(t.country ?? "Honduras")} />
          <select name="scope" defaultValue={String(t.scope ?? "nacional")}><option value="nacional">Nacional</option><option value="internacional">Internacional</option></select>
          <select name="currency" defaultValue={String(t.currency ?? "HNL")}><option value="HNL">HNL</option><option value="USD">USD</option></select>
          <input name="start_date" type="date" defaultValue={String(t.start_date).slice(0, 10)} />
          <input name="end_date" type="date" defaultValue={String(t.end_date).slice(0, 10)} />
          <select name="status" defaultValue={String(t.status)}><option value="upcoming">Próximo</option><option value="live">En juego</option><option value="completed">Finalizado</option></select>
          <input name="external_url" defaultValue={String(t.external_url ?? "")} />
          <textarea name="description" defaultValue={String(t.description ?? "")} />
          <label><input name="registration_open" type="checkbox" defaultChecked={Boolean(t.registration_open)} /> Inscripciones</label>
          <label><input name="featured" type="checkbox" defaultChecked={Boolean(t.featured)} /> Destacado</label>
          <label><input name="federated_required" type="checkbox" defaultChecked={Boolean(t.federated_required)} /> Federado requerido</label>
          <div className="row">
            <button className="btn">Guardar</button>
            <button className="btn danger" type="button" onClick={() => act({ action: "deleteTournament", id: t.id })}>Eliminar</button>
          </div>
        </form>
          {((data.categories as AnyRow[]) ?? [])
            .filter((c) => Number(c.tournament_id) === Number(t.id))
            .map((c) => (
              <div key={String(c.id)} className="row">
                <span>{String(c.name)}</span>
                <input defaultValue={String(c.prize_first)} id={`p1-${c.id}`} />
                <input defaultValue={String(c.prize_second)} id={`p2-${c.id}`} />
                <button
                  className="btn secondary"
                  type="button"
                  onClick={() =>
                    act({
                      action: "saveCategory",
                      id: c.id,
                      name: c.name,
                      prize_first: (document.getElementById(`p1-${c.id}`) as HTMLInputElement).value,
                      prize_second: (document.getElementById(`p2-${c.id}`) as HTMLInputElement).value,
                      max_pairs: c.max_pairs,
                    })
                  }
                >
                  Premios
                </button>
              </div>
            ))}
          <form
            className="row"
            action={(form) => act({ action: "saveSponsor", tournament_id: t.id, name: form.get("sponsor"), tier: "oficial" })}
          >
            <input name="sponsor" placeholder="Nuevo patrocinador" />
            <button className="btn secondary">Agregar patrocinador</button>
          </form>
          {((data.sponsors as AnyRow[]) ?? [])
            .filter((s) => Number(s.tournament_id) === Number(t.id))
            .map((s) => (
              <div key={String(s.id)} className="row">
                <span>{String(s.name)}</span>
                <button className="btn danger" type="button" onClick={() => act({ action: "deleteSponsor", id: s.id })}>Quitar</button>
              </div>
            ))}
        </article>
      ))}
    </div>
  );
}

function ClubAdmin({
  data,
  act,
  clubCode,
}: {
  data: AnyRow;
  act: (payload: AnyRow) => Promise<void>;
  clubCode: string;
}) {
  const clubs = (data.clubs as AnyRow[]) ?? [];
  const players = (data.players as AnyRow[]) ?? [];
  return (
    <div className="grid">
      {clubCode ? <p className="ok">Código nuevo: {clubCode}. Cópialo ahora; no se vuelve a mostrar.</p> : null}
      <form className="card form" style={{ padding: 16 }} action={(form) => act({ action: "saveClub", name: form.get("name"), city: form.get("city"), affiliated: true })}>
        <input name="name" placeholder="Nombre del club" required />
        <input name="city" placeholder="Ciudad" />
        <button className="btn">Crear club</button>
      </form>
      {clubs.map((club) => (
        <article key={String(club.id)} className="person">
          <strong>{String(club.name)}</strong>
          <div className="muted">{String(club.city)} · {club.has_code ? "Código activo" : "Sin código"}</div>
          <div className="row">
            <button className="btn" onClick={() => act({ action: "generateClubCode", id: club.id })}>Generar código</button>
            <button className="btn danger" onClick={() => act({ action: "deleteClub", id: club.id })}>Eliminar</button>
          </div>
        </article>
      ))}
      <h2>Jugadores</h2>
      {players.map((player) => (
        <article key={String(player.id)} className="person">
          <strong>{String(player.full_name)}</strong>
          <div className="muted">{String(player.status)} {player.carnet_number ? `· ${player.carnet_number}` : ""}</div>
          <div className="row">
            <select id={`club-${player.id}`} defaultValue={String(player.club_id ?? clubs[0]?.id ?? "")}>
              {clubs.map((club) => (
                <option key={String(club.id)} value={String(club.id)}>{String(club.name)}</option>
              ))}
            </select>
            <button
              className="btn"
              onClick={() =>
                act({
                  action: "grantFederation",
                  player_id: player.id,
                  club_id: (document.getElementById(`club-${player.id}`) as HTMLSelectElement).value,
                })
              }
            >
              Federar
            </button>
            <button className="btn secondary" onClick={() => act({ action: "revokeFederation", player_id: player.id })}>Revocar</button>
          </div>
        </article>
      ))}
    </div>
  );
}

function ResultsAdmin({
  data,
  act,
  tournamentId,
}: {
  data: AnyRow;
  act: (payload: AnyRow) => Promise<void>;
  tournamentId: number;
}) {
  const results = ((data.results as AnyRow[]) ?? []).filter((row) => Number(row.tournament_id) === tournamentId);
  return (
    <div className="grid">
      <p className="muted">Edita podios y finales del archivo. Si el marcador no está publicado, déjalo vacío: el sitio muestra “Resultado por confirmar”.</p>
      <form
        className="card form"
        style={{ padding: 16 }}
        action={(form) =>
          act({
            action: "saveResult",
            tournament_id: tournamentId,
            category: form.get("category"),
            round_label: form.get("round_label"),
            place: form.get("place"),
            pair_label: form.get("pair_label"),
            opponent_label: form.get("opponent_label"),
            score_text: form.get("score_text"),
            result_status: form.get("result_status"),
            notes: form.get("notes"),
          })
        }
      >
        <strong>Nuevo resultado</strong>
        <input name="category" placeholder="Categoría" required />
        <input name="round_label" placeholder="Ronda" defaultValue="Final" />
        <select name="place" defaultValue="finalistas">
          <option value="campeon">Campeón</option>
          <option value="subcampeon">Subcampeón</option>
          <option value="tercero">3er lugar</option>
          <option value="finalistas">Finalistas</option>
        </select>
        <input name="pair_label" placeholder="Pareja o equipo" required />
        <input name="opponent_label" placeholder="Rival" />
        <input name="score_text" placeholder="Marcador, si está verificado" />
        <select name="result_status" defaultValue="por_confirmar">
          <option value="por_confirmar">Resultado por confirmar</option>
          <option value="verificado">Verificado</option>
        </select>
        <input name="notes" placeholder="Nota" />
        <button className="btn">Guardar resultado</button>
      </form>
      {results.map((row) => (
        <form
          key={String(row.id)}
          className="card form"
          style={{ padding: 14 }}
          action={(form) =>
            act({
              action: "saveResult",
              id: row.id,
              tournament_id: tournamentId,
              category: form.get("category"),
              round_label: form.get("round_label"),
              place: form.get("place"),
              pair_label: form.get("pair_label"),
              opponent_label: form.get("opponent_label"),
              score_text: form.get("score_text"),
              result_status: form.get("result_status"),
              notes: form.get("notes"),
            })
          }
        >
          <input name="category" defaultValue={String(row.category ?? "")} />
          <input name="round_label" defaultValue={String(row.round_label ?? "")} />
          <input name="place" defaultValue={String(row.place ?? "")} />
          <input name="pair_label" defaultValue={String(row.pair_label ?? "")} required />
          <input name="opponent_label" defaultValue={String(row.opponent_label ?? "")} />
          <input name="score_text" placeholder="Marcador" defaultValue={String(row.score_text ?? "")} />
          <select name="result_status" defaultValue={String(row.result_status ?? "por_confirmar")}>
            <option value="por_confirmar">Resultado por confirmar</option>
            <option value="verificado">Verificado</option>
          </select>
          <input name="notes" defaultValue={String(row.notes ?? "")} />
          <div className="row">
            <button className="btn">Actualizar</button>
            <button className="btn danger" type="button" onClick={() => act({ action: "deleteResult", id: row.id })}>Eliminar</button>
          </div>
        </form>
      ))}
    </div>
  );
}

function PointsAdmin({ data, act }: { data: AnyRow; act: (payload: AnyRow) => Promise<void> }) {
  const entries = (data.pointEntries as AnyRow[]) ?? [];
  const [query, setQuery] = useState("");
  const matches = ((data.matches as AnyRow[]) ?? []).filter((m) => m.status === "completed" && m.pair1_id && m.pair2_id);
  const pairs = (data.pairs as AnyRow[]) ?? [];
  const categories = (data.categories as AnyRow[]) ?? [];
  const tournaments = (data.tournaments as AnyRow[]) ?? [];
  const [matchId, setMatchId] = useState<number | "">("");
  const selected = matches.find((m) => Number(m.id) === Number(matchId));
  const p1 = pairs.find((p) => Number(p.id) === Number(selected?.pair1_id));
  const p2 = pairs.find((p) => Number(p.id) === Number(selected?.pair2_id));
  const categoryName = categories.find((c) => Number(c.id) === Number(selected?.category_id))?.name ?? "";
  const players = selected && p1 && p2
    ? [
        { name: String(p1.player1_name), partner: String(p1.player2_name), opponents: `${p2.player1_name} / ${p2.player2_name}`, won: Number(selected.winner_pair_id) === Number(p1.id) },
        { name: String(p1.player2_name), partner: String(p1.player1_name), opponents: `${p2.player1_name} / ${p2.player2_name}`, won: Number(selected.winner_pair_id) === Number(p1.id) },
        { name: String(p2.player1_name), partner: String(p2.player2_name), opponents: `${p1.player1_name} / ${p1.player2_name}`, won: Number(selected.winner_pair_id) === Number(p2.id) },
        { name: String(p2.player2_name), partner: String(p2.player1_name), opponents: `${p1.player1_name} / ${p1.player2_name}`, won: Number(selected.winner_pair_id) === Number(p2.id) },
      ]
    : [];

  return (
    <div className="grid">
      <p className="muted">Los marcadores no cambian este libro. Puedes sumar o restar puntos a cada jugador por separado.</p>
      <button className="btn secondary" onClick={() => act({ action: "suggestPoints" })}>
        Sugerir puntos solo donde aún no hay asiento
      </button>
      <form
        className="card form"
        style={{ padding: 16 }}
        action={(form) =>
          act({
            action: "savePointEntry",
            player_name: form.get("player_name"),
            category: form.get("category"),
            tournament_id: form.get("tournament_id"),
            partner_name: form.get("partner_name"),
            opponents: form.get("opponents"),
            result: form.get("result"),
            points_delta: form.get("points_delta"),
            reason: form.get("reason"),
          })
        }
      >
        <strong>Asiento manual</strong>
        <input name="player_name" placeholder="Jugador" required />
        <input name="category" placeholder="Categoría" defaultValue="Avanzado" required />
        <select name="tournament_id" defaultValue="">
          <option value="">Sin torneo</option>
          {tournaments.map((t) => (
            <option key={String(t.id)} value={String(t.id)}>{String(t.name)}</option>
          ))}
        </select>
        <input name="partner_name" placeholder="Pareja" />
        <input name="opponents" placeholder="Rivales" />
        <select name="result" defaultValue="Ajuste">
          <option>Victoria</option>
          <option>Derrota</option>
          <option>Ajuste</option>
        </select>
        <input name="points_delta" type="number" step="1" placeholder="+120 o -15" required />
        <input name="reason" placeholder="Motivo" />
        <button className="btn">Guardar puntos</button>
      </form>

      <label>
        Cargar partido terminado
        <select value={matchId} onChange={(e) => setMatchId(e.target.value ? Number(e.target.value) : "")}>
          <option value="">Elegir partido</option>
          {matches.slice(0, 80).map((m) => {
            const a = pairs.find((p) => Number(p.id) === Number(m.pair1_id));
            const b = pairs.find((p) => Number(p.id) === Number(m.pair2_id));
            return (
              <option key={String(m.id)} value={String(m.id)}>
                #{String(m.id)} · {String(m.round_label)} · {a ? `${a.player1_name}/${a.player2_name}` : ""} vs {b ? `${b.player1_name}/${b.player2_name}` : ""}
              </option>
            );
          })}
        </select>
      </label>
      {players.map((player) => (
        <form
          key={player.name}
          className="card form"
          style={{ padding: 14 }}
          action={(form) =>
            act({
              action: "savePointEntry",
              player_name: player.name,
              category: categoryName,
              tournament_id: selected?.tournament_id,
              match_id: selected?.id,
              partner_name: player.partner,
              opponents: player.opponents,
              result: player.won ? "Victoria" : "Derrota",
              points_delta: form.get("points_delta"),
              reason: form.get("reason"),
            })
          }
        >
          <strong>{player.name}</strong>
          <div className="muted">Con {player.partner} · vs {player.opponents} · {player.won ? "Victoria" : "Derrota"}</div>
          <input name="points_delta" type="number" placeholder="Puntos + o -" required />
          <input name="reason" placeholder="Motivo" defaultValue="Asignación manual desde el partido" />
          <button className="btn">Asignar a {player.name}</button>
        </form>
      ))}

      <label>
        Buscar jugador en el libro
        <input value={query} onChange={(e) => setQuery(e.target.value)} placeholder="Nombre" />
      </label>
      {entries
        .filter((entry) => String(entry.player_name).toLowerCase().includes(query.trim().toLowerCase()))
        .slice(0, 80)
        .map((entry) => (
        <article key={String(entry.id)} className="person">
          <strong>{String(entry.player_name)}</strong> · {String(entry.category)} · {String(entry.points_delta)} pts
          <div className="muted">{String(entry.result)} · {String(entry.partner_name || "—")} vs {String(entry.opponents || "—")}</div>
          <div className="muted">{String(entry.reason)} · {String(entry.source)}</div>
          <div className="row">
            <button
              className="btn secondary"
              onClick={() => {
                const next = window.prompt("Nuevos puntos", String(entry.points_delta));
                if (next == null) return;
                act({ action: "savePointEntry", ...entry, points_delta: next });
              }}
            >
              Editar puntos
            </button>
            <button className="btn danger" onClick={() => act({ action: "deletePointEntry", id: entry.id })}>Eliminar</button>
          </div>
        </article>
      ))}
    </div>
  );
}

function StoreAdmin({ data, act }: { data: AnyRow; act: (payload: AnyRow) => Promise<void> }) {
  const products = (data.products as AnyRow[]) ?? [];
  return (
    <div className="grid">
      <form className="card form" style={{ padding: 16 }} action={(form) => act({ action: "saveWhatsapp", whatsapp: form.get("whatsapp") })}>
        <label>WhatsApp de la tienda<input name="whatsapp" defaultValue={String(data.whatsapp ?? "")} /></label>
        <button className="btn">Guardar WhatsApp</button>
      </form>
      <ProductForm act={act} />
      {products.map((product) => (
        <ProductForm key={String(product.id)} product={product} act={act} />
      ))}
    </div>
  );
}

function ProductForm({ product, act }: { product?: AnyRow; act: (payload: AnyRow) => Promise<void> }) {
  return (
    <form
      className="card form"
      style={{ padding: 16 }}
      action={async (form) => {
        const file = form.get("photo");
        let image_url = String(form.get("image_url") ?? product?.image_url ?? "");
        if (file instanceof File && file.size > 0 && file.size < 180000) {
          image_url = await new Promise((resolve) => {
            const reader = new FileReader();
            reader.onload = () => resolve(String(reader.result ?? ""));
            reader.readAsDataURL(file);
          });
        }
        await act({
          action: "saveProduct",
          id: product?.id,
          name: form.get("name"),
          category: form.get("category"),
          description: form.get("description"),
          image_url,
          price: form.get("price"),
          federated_price: form.get("federated_price"),
          stock: form.get("stock"),
          active: form.get("active") === "on",
        });
      }}
    >
      <input name="name" placeholder="Nombre" defaultValue={String(product?.name ?? "")} required />
      <select name="category" defaultValue={String(product?.category ?? "accesorios")}>
        <option value="palas">Palas</option>
        <option value="pelotas">Pelotas</option>
        <option value="accesorios">Accesorios</option>
        <option value="combos">Combos</option>
      </select>
      <textarea name="description" defaultValue={String(product?.description ?? "")} />
      <input name="image_url" placeholder="URL de foto" defaultValue={String(product?.image_url ?? "")} />
      <input name="photo" type="file" accept="image/*" />
      <input name="price" type="number" placeholder="Precio L" defaultValue={String(product?.price ?? "")} />
      <input name="federated_price" type="number" placeholder="Precio federado" defaultValue={String(product?.federated_price ?? "")} />
      <input name="stock" type="number" placeholder="Stock" defaultValue={String(product?.stock ?? 0)} />
      <label><input name="active" type="checkbox" defaultChecked={product ? Boolean(product.active) : true} /> Activo</label>
      <div className="row">
        <button className="btn">{product ? "Guardar producto" : "Crear producto"}</button>
        {product ? <button className="btn danger" type="button" onClick={() => act({ action: "deleteProduct", id: product.id })}>Eliminar</button> : null}
      </div>
    </form>
  );
}
