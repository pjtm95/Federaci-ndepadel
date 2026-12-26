"use client";

import { useState } from "react";

type Player = {
  id: number;
  full_name: string;
  email: string | null;
  city: string;
  status: string;
  carnet_number: string | null;
  club_id: number | null;
};

export function ClubLogin({ clubs }: { clubs: { slug: string; name: string }[] }) {
  const [error, setError] = useState("");
  async function submit(formData: FormData) {
    setError("");
    const res = await fetch("/api/club/login", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ slug: formData.get("slug"), code: formData.get("code") }),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo entrar.");
    else window.location.reload();
  }
  return (
    <form className="card form" style={{ padding: 16 }} action={submit}>
      <label>
        Club afiliado
        <select name="slug">
          {clubs.map((club) => (
            <option key={club.slug} value={club.slug}>{club.name}</option>
          ))}
        </select>
      </label>
      <label>Código de acceso<input name="code" required /></label>
      {error ? <p className="error">{error}</p> : null}
      <button className="btn">Entrar al portal</button>
    </form>
  );
}

export function ClubDesk({ clubName }: { clubName: string }) {
  const [q, setQ] = useState("");
  const [players, setPlayers] = useState<Player[]>([]);
  const [error, setError] = useState("");
  async function search() {
    const res = await fetch(`/api/club?q=${encodeURIComponent(q)}`);
    const data = await res.json();
    setPlayers(data.players ?? []);
  }
  async function act(action: "grant" | "revoke", player_id: number) {
    setError("");
    const res = await fetch("/api/club", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ action, player_id }),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo actualizar.");
    else search();
  }
  return (
    <div className="grid">
      <div className="row">
        <strong>{clubName}</strong>
        <button
          className="btn secondary"
          onClick={async () => {
            await fetch("/api/club/logout", { method: "POST" });
            window.location.reload();
          }}
        >
          Salir
        </button>
      </div>
      <div className="row">
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder="Buscar jugador por nombre, correo o carnet" />
        <button className="btn" onClick={search}>Buscar</button>
      </div>
      {error ? <p className="error">{error}</p> : null}
      {players.map((player) => (
        <article key={player.id} className="person">
          <strong>{player.full_name}</strong>
          <div className="muted">{player.email || "Sin cuenta"} · {player.city} · {player.status}</div>
          {player.carnet_number ? <div>{player.carnet_number}</div> : null}
          <div className="row" style={{ marginTop: 8 }}>
            <button className="btn" onClick={() => act("grant", player.id)}>Federar</button>
            <button className="btn secondary" onClick={() => act("revoke", player.id)}>Revocar</button>
          </div>
        </article>
      ))}
    </div>
  );
}
