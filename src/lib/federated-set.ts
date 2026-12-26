import { federatedNameMap } from "./players";

export async function federatedNameSet() {
  const map = await federatedNameMap();
  return new Set([...map.values()].map((p) => p.full_name));
}
