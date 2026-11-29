// Where the backend API lives. Empty (the default) means the same origin as the page: in development Vite proxies
// /api and /ws to :5080. When hosted, the API is a separate Azure Web App, and its URL comes from:
//   1. window.__STODASH_CONFIG__.apiBaseUrl, set by /config.js. server.mjs writes that file at request time from the
//      API_BASE_URL environment variable (an App Setting), so changing it needs a restart, not a rebuild.
//   2. VITE_API_BASE_URL, baked in at build time (e.g. `$env:VITE_API_BASE_URL='https://…'; npm run build`).

declare global {
  interface Window {
    __STODASH_CONFIG__?: { apiBaseUrl?: string }
  }
}

function resolveApiBase(): string {
  const runtime = typeof window === 'undefined' ? undefined : window.__STODASH_CONFIG__?.apiBaseUrl
  const raw = (runtime || import.meta.env.VITE_API_BASE_URL || '').trim()
  return raw.replace(/\/+$/, '')
}

/** The API's origin (and optional path prefix) without a trailing slash, or '' for the page's own origin. */
export const API_BASE = resolveApiBase()

/** An absolute or same-origin URL for an API path such as `/api/quote/AAPL`. */
export function apiUrl(path: string): string {
  return API_BASE + path
}

/** A ws:// or wss:// URL for a WebSocket path such as `/ws/quotes`. */
export function wsUrl(path: string): string {
  const base = new URL(API_BASE || location.origin, location.href)
  const scheme = base.protocol === 'https:' ? 'wss:' : 'ws:'
  return `${scheme}//${base.host}${base.pathname.replace(/\/+$/, '')}${path}`
}
