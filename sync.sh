#!/bin/sh

# Environment Variables with Defaults
QBIT_IP="${QBIT_IP:-localhost}"
QBIT_PORT="${QBIT_PORT:-8080}"
PORT_FILE="/tmp/gluetun/forwarded_port"

echo "Starting Gluetun-qBittorrent Port Sync..."
echo "Target: http://$QBIT_IP:$QBIT_PORT"

# Wait for services to fully initialize
sleep 10

if [ -f "$PORT_FILE" ]; then
    VPN_PORT=$(cat "$PORT_FILE")
    TARGET_URL="http://$QBIT_IP:$QBIT_PORT"
    
    echo "Forwarded port detected: $VPN_PORT"
    echo "Updating qBittorrent preferences..."
    
    RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" -X POST "$TARGET_URL/api/v2/app/setPreferences" \
        --header "Referer: $TARGET_URL" \
        --header "Origin: $TARGET_URL" \
        --data-urlencode "json={\"listen_port\": $VPN_PORT, \"upnp\": false}")

    if [ "$RESPONSE" = "200" ]; then
        echo "Successfully synced port $VPN_PORT."
        exit 0
    else
        echo "Error: Received HTTP $RESPONSE from qBittorrent."
        exit 1
    fi
else
    echo "Error: $PORT_FILE not found. Ensure Gluetun is connected and volume is mapped."
    exit 1
fi