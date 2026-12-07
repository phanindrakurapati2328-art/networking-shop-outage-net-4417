# NET-4417: Linux Networking Troubleshooting — Internal Shop Outage

## Project Overview

This project documents the troubleshooting of a simulated internal shop outage.

**Ticket:** NET-4417  
**Priority:** High  
**Environment:** Linux

## Incident

The internal shop website was unavailable.

Expected access:

    curl http://shop.internal:8080/

Expected page content:

    Welcome to the shop

## Architecture

Client
  |
  v
shop.internal
  |
  v
/etc/hosts
  |
  v
NGINX — Port 8080
  |
  v
Python HTTP Server — Port 9000
  |
  v
/opt/shop/www/index.html

## Required Components

- Hostname resolves to 127.0.0.1.
- NGINX listens on port 8080.
- NGINX proxies requests to 127.0.0.1:9000.
- Python HTTP server serves /opt/shop/www.
- The page contains "Welcome to the shop".
- Firewall does not block port 8080.

## Troubleshooting Performed

- Corrected the shop.internal hostname mapping.
- Verified the website content.
- Identified the Python backend running on the wrong port.
- Started the Python backend on port 9000.
- Started NGINX and verified its listener on port 8080.
- Verified the NGINX configuration syntax.

## Current Validation Status

The hostname, backend, and NGINX listener were verified.

End-to-end validation is still pending because the request through NGINX timed out during the lab.

## Skills Practised

- Linux networking troubleshooting
- Hostname resolution and /etc/hosts
- TCP port and listener inspection
- NGINX service management
- Reverse proxy configuration
- Python HTTP server management
- Firewall inspection
- curl-based troubleshooting
