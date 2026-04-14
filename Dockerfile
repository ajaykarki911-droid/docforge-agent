# ─────────────────────────────────────────────────────────
# DocForge — Research-to-Document Agent
# Multi-stage Docker build: ElizaOS agent + custom frontend
# Deployed on Nosana decentralized GPU network
# ─────────────────────────────────────────────────────────

FROM node:23-slim AS base

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    build-essential \
    git \
    nginx \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install pnpm
RUN npm install -g pnpm@latest

# Set working directory
WORKDIR /app

# ─── Install dependencies ───
COPY package.json pnpm-lock.yaml* ./
RUN pnpm install --frozen-lockfile || pnpm install

# ─── Copy application code ───
COPY . .

# ─── Build the plugin ───
RUN pnpm build || echo "Build step optional"

# ─── Configure nginx to serve frontend and proxy API ───
RUN rm -f /etc/nginx/sites-enabled/default

COPY <<'NGINX_CONF' /etc/nginx/conf.d/docforge.conf
server {
    listen 3000;
    server_name _;

    # Serve custom frontend at root
    location / {
        root /app/frontend;
        index index.html;
        try_files $uri $uri/ /index.html;
    }

    # Proxy API requests to ElizaOS agent
    location /api/ {
        proxy_pass http://127.0.0.1:3001;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_cache_bypass $http_upgrade;
        proxy_read_timeout 120s;
        proxy_send_timeout 120s;
    }

    # Also proxy direct agent endpoints
    location ~ ^/[0-9a-f-]+/ {
        proxy_pass http://127.0.0.1:3001;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_read_timeout 120s;
        proxy_send_timeout 120s;
    }

    # Proxy /agents endpoint
    location /agents {
        proxy_pass http://127.0.0.1:3001;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_read_timeout 120s;
    }
}
NGINX_CONF

# ─── Create startup script ───
COPY <<'START_SCRIPT' /app/start.sh
#!/bin/bash
set -e

echo "╔══════════════════════════════════════════╗"
echo "║      DocForge — AI Research Agent        ║"
echo "║   Running on Nosana Decentralized GPU    ║"
echo "╚══════════════════════════════════════════╝"

# Start nginx (serves frontend + proxies API)
echo "[DocForge] Starting nginx (frontend + proxy)..."
nginx

# Start ElizaOS agent on port 3001 (nginx proxies port 3000 -> 3001)
echo "[DocForge] Starting ElizaOS agent..."
export SERVER_PORT=3001

# Try elizaos CLI first, fall back to direct node execution
if command -v elizaos &> /dev/null; then
    elizaos start --character ./characters/agent.character.json
elif [ -f "node_modules/@elizaos/cli/dist/index.js" ]; then
    node node_modules/@elizaos/cli/dist/index.js start --character ./characters/agent.character.json
else
    echo "[DocForge] Running with npx..."
    npx @elizaos/cli start --character ./characters/agent.character.json
fi
START_SCRIPT

RUN chmod +x /app/start.sh

# ─── Install ElizaOS CLI ───
RUN npm install -g @elizaos/cli || echo "CLI install via npm"

# Expose port 3000 (nginx serves everything here)
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
    CMD curl -f http://localhost:3000/ || exit 1

# Start the application
CMD ["/app/start.sh"]
