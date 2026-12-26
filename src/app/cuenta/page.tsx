import { redirect } from "next/navigation";
import { AccountForms } from "@/components/AccountForms";
import { currentPlayer } from "@/lib/current";

export const dynamic = "force-dynamic";

export default async function AccountPage() {
  const player = await currentPlayer();
  if (player) redirect("/mi-perfil");
  return (
    <main className="page">
      <div className="wrap" style={{ maxWidth: 520 }}>
        <div className="kicker">Cuenta FNPH</div>
        <h1>Entrar o crear cuenta</h1>
        <p className="muted">La cuenta nueva empieza como Jugador Normal. Úsala para el carnet, el ranking personal y el autocompletado de inscripciones.</p>
        <div style={{ marginTop: 16 }}>
          <AccountForms />
        </div>
      </div>
    </main>
  );
}
