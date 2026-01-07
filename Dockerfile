FROM alpine:latest

# Build metadata
LABEL maintainer="Eric Thomas <eric@ericthomas.ca>"
LABEL description="Syncs Gluetun forwarded port to qBittorrent WebUI"

# Install dependencies
RUN apk add --no-cache curl

# Setup script
COPY sync.sh /usr/local/bin/sync.sh
RUN chmod +x /usr/local/bin/sync.sh

ENTRYPOINT ["/usr/local/bin/sync.sh"]