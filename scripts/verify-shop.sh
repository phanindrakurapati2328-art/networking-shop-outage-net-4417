
#!/bin/bash

# NET-4417: Internal Shop Availability Verification

HOST="shop.internal"
BACKEND="http://127.0.0.1:9000/"
SHOP_URL="http://${HOST}:8080/"
EXPECTED="Welcome to the shop"

echo "======================================"
echo " NET-4417 Shop Health Verification"
echo "======================================"

echo
echo "[1] Checking hostname resolution..."

if getent hosts "$HOST" | grep -q "127.0.0.1"; then
    echo "PASS: $HOST resolves to 127.0.0.1"
else
    echo "FAIL: Hostname resolution incorrect"
    exit 1
fi

echo
echo "[2] Checking Python backend..."

BACKEND_RESPONSE=$(curl -sS --max-time 5 "$BACKEND") || {
    echo "FAIL: Backend is unavailable"
    exit 1
}

if echo "$BACKEND_RESPONSE" | grep -q "$EXPECTED"; then
    echo "PASS: Backend serves expected shop page"
else
    echo "FAIL: Expected content not found in backend"
    exit 1
fi

echo
echo "[3] Checking NGINX shop endpoint..."

SHOP_RESPONSE=$(curl -sS --max-time 5 "$SHOP_URL") || {
    echo "FAIL: Shop endpoint is unavailable"
    exit 1
}

if echo "$SHOP_RESPONSE" | grep -q "$EXPECTED"; then
    echo "PASS: Shop endpoint serves expected page"
else
    echo "FAIL: Expected content not found through NGINX"
    exit 1
fi

echo
echo "======================================"
echo "All verification checks passed!"
echo "======================================"
