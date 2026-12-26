import { sql, sqlOne } from "./db";

export type ProductRow = {
  id: number;
  name: string;
  slug: string;
  category: string;
  description: string;
  image_url: string;
  price: number;
  federated_price: number | null;
  stock: number;
  active: boolean;
  sort_order: number;
};

export type OrderRow = {
  id: number;
  customer_name: string;
  whatsapp: string;
  city: string;
  fulfillment: string;
  club_pickup: string;
  payment_method: string;
  status: string;
  player_id: number | null;
  notes: string;
  total: number;
  created_at: string;
};

export type OrderItemRow = {
  id: number;
  order_id: number;
  product_id: number | null;
  name: string;
  unit_price: number;
  quantity: number;
};

export async function listProducts(activeOnly = false) {
  const rows = await sql<ProductRow>(
    activeOnly
      ? "select * from products where active = true order by sort_order, id"
      : "select * from products order by sort_order, id",
  );
  return rows.map((row) => ({ ...row, active: Boolean(row.active) }));
}

export async function storeWhatsapp() {
  const row = await sqlOne<{ value: string }>("select value from app_kv where key = $1", [
    "store_whatsapp",
  ]);
  return row?.value || "+504 9546-4985";
}

export function whatsappDigits(value: string) {
  return value.replace(/\D/g, "");
}

export function unitPrice(product: ProductRow, federated: boolean) {
  if (federated && product.federated_price != null) return product.federated_price;
  return product.price;
}

export async function listOrders() {
  const orders = await sql<OrderRow>("select * from orders order by created_at desc, id desc");
  const items = await sql<OrderItemRow>("select * from order_items order by id");
  return orders.map((order) => ({
    ...order,
    items: items.filter((item) => item.order_id === order.id),
  }));
}
