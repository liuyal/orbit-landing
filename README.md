# Landing / Portal

Front door for the ORBIT stacks. One nginx container that:

- serves the static landing page at `/`
- terminates TLS and owns host ports 80/443
- reverse-proxies the other stacks over the shared `orbit-net` Docker network

| Path               | Upstream (default)             | Env variable                |
|--------------------|--------------------------------|-----------------------------|
| `/`                | static landing page            |                             |
| `/orbit/`          | `http://frontend-app:80`       | `ORBIT_FRONTEND_UPSTREAM`   |
| `/runners/`        | `http://runners-frontend:80`   | `RUNNERS_FRONTEND_UPSTREAM` |
| `/api/v1/runners/` | `http://runners-backend:5000`  | `RUNNERS_BACKEND_UPSTREAM`  |
| `/api/v1/`, `/api/`| `http://backend-app:5000`      | `ORBIT_BACKEND_UPSTREAM`    |
| `/healthz`         | portal health check            |                             |

The file server card links to `<current host>:8443/files/` (see `public/landing.js`).

## Run

```
docker network create orbit-net      # once
docker compose up -d --build
```

Upstream containers must join `orbit-net` (`networks: orbit-net: external: true`) and should not publish 80/443.
Upstreams are resolved per request, so the portal starts even if a stack is down (that path returns 502).

## Requirements for the proxied apps

- Angular apps are built with `--base-href /orbit/` and `--base-href /runners/` and serve their files under that prefix
  (SPA fallback to `/orbit/index.html` / `/runners/index.html`). The portal forwards the full original path unchanged.
- The runners API must be served under `/api/v1/runners/`.

## Certificates

A self-signed certificate is generated on first start. To use your own, mount a folder containing `nginx.crt` and `nginx.key`
at `/etc/nginx/ssl` (see the commented volume in `docker/docker-compose.yml`).
