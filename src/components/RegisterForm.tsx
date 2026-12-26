"use client";

import { useState } from "react";
import type { CategoryRow } from "@/lib/types";

export function RegisterForm({
  slug,
  categories,
  open,
  federatedRequired,
  defaults,
}: {
  slug: string;
  categories: CategoryRow[];
  open: boolean;
  federatedRequired: boolean;
  defaults?: { player1_name: string; phone: string; club: string; city: string; category: string };
}) {
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  async function onSubmit(formData: FormData) {
    setError("");
    setMessage("");
    const res = await fetch("/api/inscripciones", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({
        slug,
        player1_name: formData.get("player1_name"),
        player2_name: formData.get("player2_name"),
        phone: formData.get("phone"),
        category_id: Number(formData.get("category_id")),
        club: formData.get("club"),
        city: formData.get("city"),
        notes: formData.get("notes"),
      }),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo inscribir.");
    else {
      setMessage("Inscripción recibida. El club confirmará el pago.");
      window.location.reload();
    }
  }
  if (!open) return <p className="notice">Las inscripciones de este torneo están cerradas.</p>;
  return (
    <form className="card form" style={{ padding: 16 }} action={onSubmit}>
      {federatedRequired ? <p className="notice">Este torneo requiere Jugador Federado FNPH en ambos integrantes.</p> : null}
      {defaults ? (
        <button
          type="button"
          className="btn secondary"
          onClick={() => {
            const form = document.querySelector("form");
            if (!form) return;
            (form.elements.namedItem("player1_name") as HTMLInputElement).value = defaults.player1_name;
            (form.elements.namedItem("phone") as HTMLInputElement).value = defaults.phone;
            (form.elements.namedItem("club") as HTMLInputElement).value = defaults.club;
            (form.elements.namedItem("city") as HTMLInputElement).value = defaults.city;
          }}
        >
          Autocompletar con mi perfil
        </button>
      ) : null}
      <label>Jugador 1<input name="player1_name" required defaultValue={defaults?.player1_name ?? ""} /></label>
      <label>Jugador 2<input name="player2_name" required /></label>
      <label>WhatsApp / teléfono<input name="phone" required defaultValue={defaults?.phone ?? ""} /></label>
      <label>
        Categoría
        <select name="category_id" defaultValue={categories.find((c) => c.name === defaults?.category)?.id ?? categories[0]?.id}>
          {categories.map((c) => (
            <option key={c.id} value={c.id}>{c.name}</option>
          ))}
        </select>
      </label>
      <label>Club<input name="club" defaultValue={defaults?.club ?? ""} /></label>
      <label>Ciudad<input name="city" defaultValue={defaults?.city ?? ""} /></label>
      <label>Notas de disponibilidad<textarea name="notes" rows={3} /></label>
      {error ? <p className="error">{error}</p> : null}
      {message ? <p className="ok">{message}</p> : null}
      <button className="btn" type="submit">Enviar inscripción</button>
    </form>
  );
}
