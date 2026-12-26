import { StoreClient } from "@/components/StoreClient";
import { currentPlayer } from "@/lib/current";
import { listProducts, storeWhatsapp } from "@/lib/store";

export const dynamic = "force-dynamic";

export default async function StorePage() {
  const [products, whatsapp, player] = await Promise.all([listProducts(true), storeWhatsapp(), currentPlayer()]);
  return (
    <main className="page">
      <div className="wrap">
        <div className="kicker">Tienda oficial</div>
        <h1>Tienda FNPH</h1>
        <p className="muted">Palas, pelotas y accesorios. Los jugadores federados ven su precio de miembro al iniciar sesión.</p>
        <div style={{ marginTop: 16 }}>
          <StoreClient
            products={products}
            whatsapp={whatsapp}
            federated={player?.status === "federado"}
            defaults={player ? { name: player.full_name, phone: player.phone, city: player.city } : undefined}
          />
        </div>
      </div>
    </main>
  );
}
