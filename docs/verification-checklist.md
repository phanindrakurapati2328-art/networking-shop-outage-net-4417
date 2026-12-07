# NET-4417 — Verification Checklist

## 1. Hostname Resolution

- [x] Check `shop.internal` using `getent hosts`.
- [x] Correct `/etc/hosts` mapping to `127.0.0.1`.
- [x] Verify hostname resolution.

## 2. Website Content

- [x] Confirm `/opt/shop/www/index.html` exists.
- [x] Confirm the page contains `Welcome to the shop`.

## 3. Python Backend

- [x] Identify the backend running on the incorrect port 9001.
- [x] Stop the incorrect backend process.
- [x] Start Python HTTP server on port 9000.
- [x] Verify port 9000 is listening.
- [x] Test backend directly using curl.

## 4. NGINX

- [x] Start NGINX.
- [x] Verify NGINX configuration using `nginx -t`.
- [x] Verify NGINX listens on port 8080.
- [x] Confirm reverse proxy points to `127.0.0.1:9000`.

## 5. Firewall

- [ ] Inspect INPUT firewall rules.
- [ ] Confirm no rule blocks TCP port 8080.

## 6. End-to-End Acceptance

- [ ] Run `curl http://shop.internal:8080/`.
- [ ] Confirm HTTP response contains `Welcome to the shop`.
- [ ] Confirm the complete request path works.

## Current Result

**Status: Partially verified — end-to-end acceptance pending.**

The hostname, backend, and NGINX listener were verified individually. The NGINX proxy request timed out during the lab, so the incident should not yet be marked resolved.
