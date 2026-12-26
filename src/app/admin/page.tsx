import { AdminApp, AdminLogin } from "@/components/AdminApp";
import { adminPasswordConfigured } from "@/lib/auth";
import { isAdmin } from "@/lib/current";

export const dynamic = "force-dynamic";

export default async function AdminPage() {
  const configured = adminPasswordConfigured();
  const authed = configured && (await isAdmin());
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Organización</div>
        <h1>Admin FNPH</h1>
        <p className="muted">Marcador en vivo, torneos, clubes y tienda.</p>
        <div style={{ marginTop: 16 }}>{authed ? <AdminApp /> : <AdminLogin locked={!configured} />}</div>
      </div>
    </main>
  );
}
