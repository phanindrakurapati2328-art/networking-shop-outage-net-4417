# NET-4417 — Troubleshooting Runbook

## 1. Check Hostname Resolution

```bash
getent hosts shop.internal
```

Expected:

```text
127.0.0.1 shop.internal
```

If the hostname points to an incorrect IP, inspect `/etc/hosts`:

```bash
cat /etc/hosts
```

Correct the mapping to:

```text
127.0.0.1 shop.internal
```

## 2. Check the Python Backend

Check whether port 9000 is listening:

```bash
ss -tlnp | grep 9000
```

Test the backend directly:

```bash
curl -v http://127.0.0.1:9000/
```

Expected response: the shop HTML page containing `Welcome to the shop`.

If the backend is not running, start it:

```bash
nohup python3 -m http.server 9000 --directory /opt/shop/www \
  >/var/log/shop-backend.log 2>&1 &
```

## 3. Check NGINX Configuration

Inspect the site configuration:

```bash
cat /etc/nginx/sites-enabled/shop
```

Expected configuration:

```nginx
server {
    listen 8080;
    server_name shop.internal;

    location / {
        proxy_pass http://127.0.0.1:9000;
        proxy_set_header Host $host;
    }
}
```

Validate the configuration:

```bash
nginx -t
```

Check NGINX status:

```bash
systemctl status nginx
```

Start NGINX if required:

```bash
systemctl start nginx
```

## 4. Check Listening Ports

```bash
ss -tlnp | grep -E ':8080|:9000'
```

Expected:
- NGINX listens on port 8080.
- Python listens on port 9000.

## 5. Inspect Firewall Rules

Inspect INPUT rules:

```bash
iptables -L INPUT -n --line-numbers
```

Check for rules blocking TCP port 8080.

Only remove a blocking rule after confirming the exact rule:

```bash
iptables -D INPUT -p tcp --dport 8080 -j DROP
```

Do not execute this command unless that exact rule exists.

## 6. End-to-End Verification

```bash
curl -v http://shop.internal:8080/
```

Expected page content:

```text
Welcome to the shop
```

## Troubleshooting Principle

Test each layer independently before testing the complete request path:

1. Hostname resolution
2. Python backend
3. NGINX service and configuration
4. Firewall
5. End-to-end HTTP request
