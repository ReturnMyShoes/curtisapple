const WINDOW_MS = 10 * 60 * 1000; // 10 minutes
const MAX = 3;

const log = new Map<string, number[]>();

export function checkRateLimit(ip: string): boolean {
  const now = Date.now();
  const times = (log.get(ip) ?? []).filter(t => now - t < WINDOW_MS);
  if (times.length >= MAX) return false;
  log.set(ip, [...times, now]);
  return true;
}
