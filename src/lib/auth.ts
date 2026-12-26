import { createHmac, randomBytes, scrypt as scryptCb, timingSafeEqual } from "node:crypto";
import { promisify } from "node:util";
import { cookies } from "next/headers";
import { sql, sqlOne } from "./db";

const scrypt = promisify(scryptCb);

export type SessionKind = "player" | "club" | "admin";

const COOKIE: Record<SessionKind, string> = {
  player: "fnph_player",
  club: "fnph_club",
  admin: "fnph_admin",
};

export async function hashSecret(value: string): Promise<string> {
  const salt = randomBytes(16).toString("hex");
  const derived = (await scrypt(value, salt, 64)) as Buffer;
  return `scrypt$${salt}$${derived.toString("hex")}`;
}

export async function verifySecret(value: string, stored: string | null | undefined): Promise<boolean> {
  if (!stored) return false;
  const [scheme, salt, hash] = stored.split("$");
  if (scheme !== "scrypt" || !salt || !hash) return false;
  const derived = (await scrypt(value, salt, 64)) as Buffer;
  const expected = Buffer.from(hash, "hex");
  if (derived.length !== expected.length) return false;
  return timingSafeEqual(derived, expected);
}

async function sessionSecret(): Promise<string> {
  const existing = await sqlOne<{ value: string }>("select value from app_kv where key = $1", [
    "session_secret",
  ]);
  if (existing?.value) return existing.value;
  const value = randomBytes(32).toString("hex");
  await sql("insert into app_kv (key, value) values ($1, $2) on conflict (key) do nothing", [
    "session_secret",
    value,
  ]);
  const again = await sqlOne<{ value: string }>("select value from app_kv where key = $1", [
    "session_secret",
  ]);
  return again?.value ?? value;
}

function sign(payload: string, secret: string) {
  return createHmac("sha256", secret).update(payload).digest("hex");
}

export async function createSession(kind: SessionKind, subjectId: number, days = 14) {
  const id = randomBytes(24).toString("hex");
  const expires = new Date(Date.now() + days * 24 * 60 * 60 * 1000);
  await sql("insert into sessions (id, kind, subject_id, expires_at) values ($1, $2, $3, $4)", [
    id,
    kind,
    subjectId,
    expires.toISOString(),
  ]);
  const secret = await sessionSecret();
  const payload = `${kind}.${id}.${expires.getTime()}`;
  const token = `${payload}.${sign(payload, secret)}`;
  const jar = await cookies();
  jar.set(COOKIE[kind], token, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    path: "/",
    expires,
  });
}

export async function clearSession(kind: SessionKind) {
  const jar = await cookies();
  const token = jar.get(COOKIE[kind])?.value;
  if (token) {
    const id = token.split(".")[1];
    if (id) await sql("delete from sessions where id = $1", [id]);
  }
  jar.set(COOKIE[kind], "", { httpOnly: true, path: "/", expires: new Date(0) });
}

export async function readSession(kind: SessionKind): Promise<number | null> {
  const jar = await cookies();
  const token = jar.get(COOKIE[kind])?.value;
  if (!token) return null;
  const parts = token.split(".");
  if (parts.length !== 4) return null;
  const [tokenKind, id, exp, mac] = parts;
  if (tokenKind !== kind || !id || !exp || !mac) return null;
  if (Number(exp) < Date.now()) return null;
  const secret = await sessionSecret();
  const payload = `${tokenKind}.${id}.${exp}`;
  const expected = sign(payload, secret);
  const a = Buffer.from(mac);
  const b = Buffer.from(expected);
  if (a.length !== b.length || !timingSafeEqual(a, b)) return null;
  const row = await sqlOne<{ subject_id: number; kind: string }>(
    "select subject_id, kind from sessions where id = $1 and expires_at > now()",
    [id],
  );
  if (!row || row.kind !== kind) return null;
  return row.subject_id;
}

export function adminPasswordConfigured(): boolean {
  return (process.env.FNPH_ADMIN_PASSWORD?.trim() ?? "") !== "";
}

export function verifyAdminPassword(password: string): boolean {
  const expected = process.env.FNPH_ADMIN_PASSWORD?.trim() ?? "";
  if (!expected) return false;
  const a = Buffer.from(password);
  const b = Buffer.from(expected);
  if (a.length !== b.length) {
    timingSafeEqual(Buffer.alloc(32), Buffer.alloc(32));
    return false;
  }
  return timingSafeEqual(a, b);
}

export function randomAccessCode(): string {
  const alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
  const bytes = randomBytes(8);
  return Array.from(bytes, (b) => alphabet[b % alphabet.length]).join("");
}

const hits = new Map<string, { count: number; reset: number }>();

export function rateLimit(key: string, max: number, windowMs: number): boolean {
  const now = Date.now();
  const current = hits.get(key);
  if (!current || current.reset < now) {
    hits.set(key, { count: 1, reset: now + windowMs });
    return true;
  }
  if (current.count >= max) return false;
  current.count += 1;
  return true;
}

export function clientKey(request: Request, prefix: string) {
  const forwarded = request.headers.get("x-forwarded-for")?.split(",")[0]?.trim();
  return `${prefix}:${forwarded || "local"}`;
}

export function assertSameOrigin(request: Request): boolean {
  const site = request.headers.get("sec-fetch-site");
  if (site) return site === "same-origin" || site === "none";
  const origin = request.headers.get("origin");
  return Boolean(origin);
}
