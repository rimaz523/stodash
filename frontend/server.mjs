// Production static server for the built frontend (Azure Web App, Linux, Node stack). No dependencies.
// Deployed next to index.html (the pipeline copies it into dist) and started with `node server.mjs`.
//
//   API_BASE_URL   The backend's URL, e.g. https://stodash-dev-dotnet-api.azurewebsites.net (App Setting).
//                  Empty or unset means the same origin as the page.
//   PORT           Set by App Service; defaults to 8080.
//
// /config.js is generated per request from those settings, so changing an App Setting only needs a restart.
// Everything else is served from this folder, with unknown paths falling back to index.html (SPA routing).

import { createReadStream } from 'node:fs'
import { stat } from 'node:fs/promises'
import { createServer } from 'node:http'
import { dirname, extname, join, normalize, sep } from 'node:path'
import { fileURLToPath } from 'node:url'

const root = dirname(fileURLToPath(import.meta.url))
const port = Number(process.env.PORT) || 8080
const apiBaseUrl = (process.env.API_BASE_URL || '').trim().replace(/\/+$/, '')

if (apiBaseUrl && !/^https?:\/\/[^\s/]+/i.test(apiBaseUrl)) {
  console.error(`API_BASE_URL must be an http(s) URL, got "${apiBaseUrl}"`)
  process.exit(1)
}

const configJs = `window.__STODASH_CONFIG__ = ${JSON.stringify({ apiBaseUrl }).replace(/</g, '\u003c')}\n`

const types = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.mjs': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.svg': 'image/svg+xml',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.ico': 'image/x-icon',
  '.webp': 'image/webp',
  '.woff': 'font/woff',
  '.woff2': 'font/woff2',
  '.txt': 'text/plain; charset=utf-8',
  '.map': 'application/json; charset=utf-8',
}

const security = {
  'X-Content-Type-Options': 'nosniff',
  'Referrer-Policy': 'strict-origin-when-cross-origin',
  'X-Frame-Options': 'DENY',
}

async function fileAt(path) {
  try {
    const info = await stat(path)
    return info.isFile() ? info : null
  } catch {
    return null
  }
}

function send(res, status, headers, body) {
  res.writeHead(status, { ...security, ...headers })
  res.end(body)
}

createServer(async (req, res) => {
  if (req.method !== 'GET' && req.method !== 'HEAD') return send(res, 405, { Allow: 'GET, HEAD' }, 'Method not allowed')

  let pathname
  try {
    pathname = decodeURIComponent(new URL(req.url ?? '/', 'http://localhost').pathname)
  } catch {
    return send(res, 400, {}, 'Bad request')
  }

  if (pathname === '/config.js')
    return send(res, 200, { 'Content-Type': types['.js'], 'Cache-Control': 'no-cache' }, req.method === 'HEAD' ? undefined : configJs)
  // Never hand out the server itself.
  if (pathname === '/server.mjs') pathname = '/'

  let file = normalize(join(root, pathname))
  if (file !== root && !file.startsWith(root + sep)) return send(res, 400, {}, 'Bad request')

  let info = await fileAt(file)
  if (!info) {
    // Missing assets are real 404s; anything else is a client-side route, so serve the app.
    if (pathname.startsWith('/assets/') || extname(pathname)) return send(res, 404, {}, 'Not found')
    file = join(root, 'index.html')
    info = await fileAt(file)
    if (!info) return send(res, 500, {}, 'index.html is missing')
  }

  const ext = extname(file).toLowerCase()
  // Vite fingerprints everything under /assets, so those can be cached forever; the rest must revalidate.
  const cache = pathname.startsWith('/assets/') ? 'public, max-age=31536000, immutable' : 'no-cache'
  res.writeHead(200, {
    ...security,
    'Content-Type': types[ext] ?? 'application/octet-stream',
    'Content-Length': info.size,
    'Cache-Control': cache,
    'Last-Modified': info.mtime.toUTCString(),
  })
  if (req.method === 'HEAD') return res.end()
  createReadStream(file).pipe(res)
}).listen(port, () => {
  console.log(`Stodash frontend on :${port}, API at ${apiBaseUrl || '(same origin)'}`)
})
