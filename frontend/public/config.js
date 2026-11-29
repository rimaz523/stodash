// Runtime settings. This default (same-origin API, as in development) ships in the build; when hosted, server.mjs
// answers /config.js itself from the API_BASE_URL environment variable instead. See src/lib/config.ts.
window.__STODASH_CONFIG__ = window.__STODASH_CONFIG__ || {}
