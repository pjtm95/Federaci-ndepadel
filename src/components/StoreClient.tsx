"use client";

import { useMemo, useState } from "react";
import { lempiras } from "@/lib/format";
import type { ProductRow } from "@/lib/store";

type CartItem = { product_id: number; quantity: number };

export function StoreClient({
  products,
  whatsapp,
  federated,
  defaults,
}: {
  products: ProductRow[];
  whatsapp: string;
  federated: boolean;
  defaults?: { name: string; phone: string; city: string };
}) {
  const [category, setCategory] = useState("todas");
  const [cart, setCart] = useState<CartItem[]>([]);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const visible = products.filter((p) => category === "todas" || p.category === category);
  const lines = useMemo(
    () =>
      cart
        .map((item) => {
          const product = products.find((p) => p.id === item.product_id);
          if (!product) return null;
          const price = federated && product.federated_price != null ? product.federated_price : product.price;
          return { ...item, product, price };
        })
        .filter(Boolean) as { product_id: number; quantity: number; product: ProductRow; price: number }[],
    [cart, products, federated],
  );
  const total = lines.reduce((sum, line) => sum + line.price * line.quantity, 0);

  function add(id: number) {
    setCart((current) => {
      const found = current.find((item) => item.product_id === id);
      if (found) return current.map((item) => (item.product_id === id ? { ...item, quantity: item.quantity + 1 } : item));
      return [...current, { product_id: id, quantity: 1 }];
    });
  }

  const waText = encodeURIComponent(
    `Hola FNPH, quiero pedir:\n${lines.map((l) => `- ${l.quantity} x ${l.product.name}`).join("\n")}\nTotal: ${lempiras(total)}`,
  );
  const waHref = `https://wa.me/${whatsapp.replace(/\D/g, "")}?text=${waText}`;

  async function submit(formData: FormData) {
    setError("");
    setMessage("");
    const res = await fetch("/api/orders", {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({
        customer_name: formData.get("customer_name"),
        whatsapp: formData.get("whatsapp"),
        city: formData.get("city"),
        fulfillment: formData.get("fulfillment"),
        club_pickup: formData.get("club_pickup"),
        payment_method: formData.get("payment_method"),
        notes: formData.get("notes"),
        items: cart,
      }),
    });
    const data = await res.json();
    if (!res.ok) setError(data.error || "No se pudo enviar el pedido.");
    else {
      setMessage(`Pedido #${data.order_id} recibido. Total ${lempiras(data.total)}.`);
      setCart([]);
    }
  }

  return (
    <div className="grid grid-2">
      <div>
        <div className="row" style={{ marginBottom: 12 }}>
          {[
            ["todas", "Todas"],
            ["palas", "Palas"],
            ["pelotas", "Pelotas"],
            ["accesorios", "Accesorios"],
            ["combos", "Combos"],
          ].map(([id, label]) => (
            <button key={id} className={`tab ${category === id ? "active" : ""}`} onClick={() => setCategory(id)}>
              {label}
            </button>
          ))}
        </div>
        <div className="grid">
          {visible.map((product) => (
            <article key={product.id} className="product">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src={product.image_url} alt={product.name} style={{ width: "100%", borderRadius: 14, background: "#0d2138" }} />
              <h3 style={{ marginTop: 10 }}>{product.name}</h3>
              <p className="muted">{product.description}</p>
              <div className="row">
                <strong>{lempiras(product.price)}</strong>
                {product.federated_price != null ? (
                  <span className="badge fed">
                    Precio Federado {lempiras(product.federated_price)}
                    {federated ? " · aplicado" : ""}
                  </span>
                ) : null}
                <span className={`badge ${product.stock > 0 ? "live" : "warn"}`}>
                  {product.stock > 0 ? `Stock ${product.stock}` : "Agotado"}
                </span>
              </div>
              <button className="btn" style={{ marginTop: 10 }} disabled={product.stock < 1} onClick={() => add(product.id)}>
                Agregar
              </button>
            </article>
          ))}
        </div>
      </div>
      <aside className="card form" style={{ padding: 16, alignSelf: "start" }}>
        <h2>Carrito</h2>
        {lines.length === 0 ? <p className="muted">Aún no hay productos.</p> : null}
        {lines.map((line) => (
          <div key={line.product_id} className="row" style={{ justifyContent: "space-between" }}>
            <span>{line.quantity} × {line.product.name}</span>
            <strong>{lempiras(line.price * line.quantity)}</strong>
          </div>
        ))}
        <strong>Total {lempiras(total)}</strong>
        {federated ? <p className="ok">Se aplicó tu Precio Federado.</p> : <p className="muted">Inicia sesión como federado para ver el descuento aplicado.</p>}
        <a className="btn teal" href={waHref} target="_blank" rel="noreferrer">Pedir por WhatsApp</a>
        <form className="form" action={submit}>
          <label>Nombre<input name="customer_name" required defaultValue={defaults?.name ?? ""} /></label>
          <label>WhatsApp<input name="whatsapp" required defaultValue={defaults?.phone ?? ""} /></label>
          <label>Ciudad<input name="city" defaultValue={defaults?.city ?? ""} /></label>
          <label>
            Entrega
            <select name="fulfillment" defaultValue="pickup">
              <option value="pickup">Retiro en club</option>
              <option value="delivery">Envío / delivery</option>
            </select>
          </label>
          <label>Club de retiro<input name="club_pickup" placeholder="Smash Padel Club" /></label>
          <label>
            Pago
            <select name="payment_method" defaultValue="contra_entrega">
              <option value="contra_entrega">Contra entrega</option>
              <option value="transferencia">Transferencia</option>
            </select>
          </label>
          <label>Notas<textarea name="notes" rows={2} /></label>
          {error ? <p className="error">{error}</p> : null}
          {message ? <p className="ok">{message}</p> : null}
          <button className="btn" disabled={cart.length === 0}>Enviar pedido</button>
        </form>
      </aside>
    </div>
  );
}
