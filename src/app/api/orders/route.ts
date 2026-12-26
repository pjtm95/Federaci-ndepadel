import { NextResponse } from "next/server";
import { assertSameOrigin, clientKey, rateLimit } from "@/lib/auth";
import { currentPlayer } from "@/lib/current";
import { sql, sqlOne } from "@/lib/db";
import { listProducts, unitPrice } from "@/lib/store";

export async function POST(request: Request) {
  if (!assertSameOrigin(request)) return NextResponse.json({ error: "Origen no válido." }, { status: 403 });
  if (!rateLimit(clientKey(request, "order"), 8, 60 * 60 * 1000)) {
    return NextResponse.json({ error: "Demasiados pedidos. Espera un momento." }, { status: 429 });
  }
  const body = await request.json().catch(() => ({}));
  const customer_name = String(body.customer_name ?? "").trim();
  const whatsapp = String(body.whatsapp ?? "").trim();
  const city = String(body.city ?? "").trim();
  const fulfillment = body.fulfillment === "delivery" ? "delivery" : "pickup";
  const club_pickup = String(body.club_pickup ?? "").trim();
  const payment_method = body.payment_method === "transferencia" ? "transferencia" : "contra_entrega";
  const notes = String(body.notes ?? "").trim().slice(0, 400);
  const items = Array.isArray(body.items) ? body.items : [];
  if (customer_name.length < 3) return NextResponse.json({ error: "Escribe tu nombre." }, { status: 400 });
  if (whatsapp.length < 8) return NextResponse.json({ error: "WhatsApp no válido." }, { status: 400 });
  if (items.length === 0 || items.length > 20) return NextResponse.json({ error: "El carrito está vacío." }, { status: 400 });

  const player = await currentPlayer();
  const federated = player?.status === "federado";
  const products = await listProducts(true);
  const lines: { product_id: number; name: string; unit_price: number; quantity: number }[] = [];
  let total = 0;
  for (const item of items) {
    const product = products.find((p) => p.id === Number(item.product_id));
    const quantity = Number(item.quantity);
    if (!product || !Number.isInteger(quantity) || quantity < 1 || quantity > 20) {
      return NextResponse.json({ error: "Hay un producto no válido en el carrito." }, { status: 400 });
    }
    if (product.stock < quantity) {
      return NextResponse.json({ error: `No hay stock suficiente de ${product.name}.` }, { status: 400 });
    }
    const price = unitPrice(product, federated);
    lines.push({ product_id: product.id, name: product.name, unit_price: price, quantity });
    total += price * quantity;
  }

  const order = await sqlOne<{ id: number }>(
    `insert into orders (customer_name, whatsapp, city, fulfillment, club_pickup, payment_method, status, player_id, notes, total)
     values ($1,$2,$3,$4,$5,$6,'pendiente',$7,$8,$9) returning id`,
    [customer_name, whatsapp, city, fulfillment, club_pickup, payment_method, player?.id ?? null, notes, total],
  );
  if (!order) return NextResponse.json({ error: "No se pudo guardar el pedido." }, { status: 500 });
  for (const line of lines) {
    await sql(
      "insert into order_items (order_id, product_id, name, unit_price, quantity) values ($1,$2,$3,$4,$5)",
      [order.id, line.product_id, line.name, line.unit_price, line.quantity],
    );
    await sql("update products set stock = stock - $2 where id = $1", [line.product_id, line.quantity]);
  }
  return NextResponse.json({ ok: true, order_id: order.id, total });
}
