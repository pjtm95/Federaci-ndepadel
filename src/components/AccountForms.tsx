"use client";

import { useState } from "react";

export function AccountForms() {
  const [mode, setMode] = useState<"login" | "register">("login");
  const [error, setError] = useState("");
  async function submit(formData: FormData) {
    setError("");
    const payload = Object.fromEntries(formData.entries());
    const res = await fetch(mode === "login" ? "/api/auth/login" : "/api/auth/register", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify(payload),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo continuar.");
    else window.location.href = "/mi-perfil";
  }
  return (
    <div className="card form" style={{ padding: 16 }}>
      <div className="row">
        <button className={`tab ${mode === "login" ? "active" : ""}`} onClick={() => setMode("login")}>Entrar</button>
        <button className={`tab ${mode === "register" ? "active" : ""}`} onClick={() => setMode("register")}>Crear cuenta</button>
      </div>
      <form className="form" action={submit}>
        {mode === "register" ? (
          <>
            <label>Nombre completo<input name="full_name" required /></label>
            <label>WhatsApp / teléfono<input name="phone" required /></label>
            <label>Ciudad<input name="city" /></label>
            <label>Club habitual<input name="club_name" /></label>
            <label>
              Categoría
              <select name="category" defaultValue="Intermedio">
                <option>Avanzado</option>
                <option>Intermedio</option>
                <option>Principiante</option>
              </select>
            </label>
          </>
        ) : null}
        <label>Correo<input name="email" type="email" required /></label>
        <label>Contraseña<input name="password" type="password" required minLength={8} /></label>
        {error ? <p className="error">{error}</p> : null}
        <button className="btn">{mode === "login" ? "Entrar" : "Registrarme como Jugador Normal"}</button>
      </form>
    </div>
  );
}

export function LogoutButton({ href = "/api/auth/logout", next = "/cuenta" }: { href?: string; next?: string }) {
  return (
    <button
      className="btn secondary"
      onClick={async () => {
        await fetch(href, { method: "POST" });
        window.location.href = next;
      }}
    >
      Cerrar sesión
    </button>
  );
}
