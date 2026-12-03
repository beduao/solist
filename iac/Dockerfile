# syntax=docker/dockerfile:1
# =============================================================================
#  Solist — Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica
#  Dockerfile multi-stage (um único arquivo gera as DUAS imagens do projeto)
#
#    alvo "app" -> imagem do container  solist-app    (runtime Bun, motor + API)
#    alvo "web" -> imagem do container  solist-nginx  (NGINX + cliente estático)
#
#  Estágios:
#    source        clona o Suroi num commit fixo e aplica o white-label Solist
#    client-build  bun install + vite build do cliente (estágio mais pesado)
#    app           runtime enxuto: só servidor + common + 1 dependência (croner)
#    web           nginx:alpine servindo o dist/ pré-comprimido (gzip_static)
#
#  Só o estágio "client-build" roda o Vite; o "app" não depende dele, então o
#  build do motor nunca disputa memória com o build do cliente.
#
#  Usado pelo docker-compose.yml (target: app / target: web). Build manual:
#    docker build -f Dockerfile --target web -t solist-web .
# =============================================================================

ARG BUN_VERSION=1.3
ARG NGINX_VERSION=1.28

# -----------------------------------------------------------------------------
# Estágio 1 — source: código-fonte do Suroi + identidade Solist
# -----------------------------------------------------------------------------
FROM oven/bun:${BUN_VERSION} AS source

# git: clone | perl: substituições | librsvg2-bin + imagemagick: favicons
# fonts-dejavu-core: fonte para rasterizar SVGs no build
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      git ca-certificates perl librsvg2-bin imagemagick fonts-dejavu-core \
 && rm -rf /var/lib/apt/lists/*

# Versão estável e reprodutível do Suroi (commit verificado em 02/12/2026,
# package.json v0.30.5). Pode ser um SHA, uma tag (ex.: v0.30.2) ou um branch.
ARG SUROI_REPO=https://github.com/HasangerGames/suroi.git
ARG SUROI_REF=bdea05766a31a6a8a14665125c8c116626784d52

WORKDIR /src
RUN git init -q . \
 && git remote add origin "${SUROI_REPO}" \
 && git fetch -q --depth 1 origin "${SUROI_REF}" \
 && git checkout -q FETCH_HEAD \
 && echo "Suroi @ $(git rev-parse --short HEAD) — $(git log -1 --format=%cd --date=short)" \
 && rm -rf .git

# Parâmetros de identidade / endereço (vêm do .env via docker-compose.yml)
ARG SOLIST_PUBLIC_HOST=auto
ARG SOLIST_PUBLIC_SCHEME=http
ARG SOLIST_REGION_NAME="Servidor Local Solist"
ARG SOLIST_SOURCE_URL=https://github.com/DCOMP-UFS/lab-redes-turma1-2026-2-repo-beduao
ARG SOLIST_ORG_NAME="Laboratório CT-12"
ARG SOLIST_DEFAULT_LANGUAGE=br

COPY scripts/apply-whitelabel.sh /usr/local/bin/apply-whitelabel.sh
RUN chmod +x /usr/local/bin/apply-whitelabel.sh \
 && SOLIST_SRC_DIR=/src \
    SOLIST_PUBLIC_HOST="${SOLIST_PUBLIC_HOST}" \
    SOLIST_PUBLIC_SCHEME="${SOLIST_PUBLIC_SCHEME}" \
    SOLIST_REGION_NAME="${SOLIST_REGION_NAME}" \
    SOLIST_SOURCE_URL="${SOLIST_SOURCE_URL}" \
    SOLIST_ORG_NAME="${SOLIST_ORG_NAME}" \
    SOLIST_DEFAULT_LANGUAGE="${SOLIST_DEFAULT_LANGUAGE}" \
    apply-whitelabel.sh

# -----------------------------------------------------------------------------
# Estágio 2 — client-build: dependências + build do cliente (Vite / PixiJS)
# -----------------------------------------------------------------------------
FROM oven/bun:${BUN_VERSION} AS client-build
WORKDIR /src
COPY --from=source /src /src

# Ajustes de memória (medidos no commit fixado, 2 vCPU):
#  - spritesheets em modo "fast" (o mesmo do `bun dev`): ~15 s e pico ~1,4 GB.
#    O modo "slow" do upstream empacota um pouco melhor, mas leva ~10 min e
#    passa de 2,3 GB de RAM -> use SPRITESHEET_SPEED=slow só no servidor do CT-12.
#  - sourcemaps desligados (não são necessários em produção).
#  - Bun em modo --smol + teto de heap do JavaScriptCore.
ARG SPRITESHEET_SPEED=fast
ARG SOLIST_BUILD_HEAP_BYTES=805306368
RUN sed -i "s/\"client\/dist\/img\/atlases\", \"slow\"/\"client\/dist\/img\/atlases\", \"${SPRITESHEET_SPEED}\"/" \
        client/vite/plugins/image-spritesheet-plugin.ts \
 && sed -i 's/sourcemap: true/sourcemap: false/' client/vite/vite.common.ts

RUN bun install --frozen-lockfile

WORKDIR /src/client
RUN BUN_JSC_forceRAMSize="${SOLIST_BUILD_HEAP_BYTES}" bun --smol --bun x vite build \
 && test -f dist/index.html \
 && grep -qi "<title>Solist" dist/index.html \
 && sed -i 's#<title>#\n<title>#; s#</title>#</title>\n#' dist/index.html \
 && find dist -type f \( -name '*.js' -o -name '*.css' -o -name '*.html' -o -name '*.svg' -o -name '*.json' \) \
      -size +1k -exec gzip -9 -k -f {} \; \
 && du -sh dist

# -----------------------------------------------------------------------------
# Alvo "app" — container solist-app (Bun: API :8000 + partidas :8001..800N)
# -----------------------------------------------------------------------------
FROM oven/bun:${BUN_VERSION}-slim AS app
ENV NODE_ENV=production \
    TZ=America/Sao_Paulo
WORKDIR /app

# Somente o necessário para o servidor rodar (o workspace exige os package.json)
COPY --from=source /src/package.json /src/bun.lock /src/bunfig.toml /src/tsconfig.json ./
COPY --from=source /src/client/package.json /src/client/tsconfig.json /src/client/tsconfig.node.json ./client/
COPY --from=source /src/tests/package.json ./tests/
COPY --from=source /src/common ./common
COPY --from=source /src/server ./server

# Instala apenas as dependências de produção do servidor (~150 KB)
RUN bun install --frozen-lockfile --production --filter '@suroi/server' \
 && chown -R bun:bun /app/server

# Entrypoint: gera server/config.json a partir das variáveis do .env
COPY --chmod=755 <<'EOF' /usr/local/bin/solist-entrypoint
#!/bin/sh
set -e
cd /app/server
bun -e '
const e = process.env;
const int = (v, d) => Number.isFinite(parseInt(v)) ? parseInt(v) : d;
const cfg = {
  $schema: "config.schema.json",
  hostname: "0.0.0.0",                   // escuta em todas as interfaces do container
  port: 8000,                            // API; partidas em 8001..(8000+maxGames)
  map: e.SOLIST_MAP || "normal",
  teamMode: e.SOLIST_TEAM_MODE || "solo",
  spawn: { mode: "default" },
  maxPlayersPerGame: int(e.SOLIST_MAX_PLAYERS_PER_GAME, 80),
  maxGames: int(e.SOLIST_MAX_GAMES, 2),
  ipHeader: "X-Real-IP",                 // IP real do aluno repassado pelo NGINX
  roles: {}                              // sem senhas/cheats de desenvolvedor
};
if (e.SOLIST_TPS) cfg.tps = int(e.SOLIST_TPS, 40);
if (e.SOLIST_MAX_CONN_PER_IP) cfg.maxSimultaneousConnections = int(e.SOLIST_MAX_CONN_PER_IP, 0);
await Bun.write("config.json", JSON.stringify(cfg, null, 4));
console.log("[solist] config.json:", JSON.stringify(cfg));
'
exec "$@"
EOF

USER bun
EXPOSE 8000
HEALTHCHECK --interval=15s --timeout=5s --start-period=60s --retries=5 \
  CMD bun -e "fetch('http://127.0.0.1:8000/api/serverInfo').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"
WORKDIR /app/server
ENTRYPOINT ["/usr/local/bin/solist-entrypoint"]
CMD ["bun", "src/server.ts"]

# -----------------------------------------------------------------------------
# Alvo "web" — container solist-nginx (frontend estático + proxy WebSocket)
# -----------------------------------------------------------------------------
FROM nginx:${NGINX_VERSION}-alpine AS web
RUN apk add --no-cache openssl \
 && rm -f /etc/nginx/conf.d/default.conf
ENV TZ=America/Sao_Paulo \
    SOLIST_SERVER_NAME=_ \
    SOLIST_FORCE_HTTPS=false \
    SOLIST_TLS_CN=solist.ct12.local \
    SOLIST_TLS_SAN="DNS:solist.ct12.local,IP:10.12.20.10"

# Configuração (template processado pelo envsubst da imagem oficial do NGINX)
COPY nginx/default.conf /etc/nginx/templates/default.conf.template

# TLS opcional: usa certificados montados em /etc/nginx/certs (fullchain.pem +
# privkey.pem); se não existirem, gera um autoassinado para a porta 443 subir.
# A porta 80 (HTTP) funciona sempre, independentemente disso.
COPY --chmod=755 <<'EOF' /docker-entrypoint.d/05-solist-tls.sh
#!/bin/sh
set -e
mkdir -p /etc/nginx/ssl
if [ -s /etc/nginx/certs/fullchain.pem ] && [ -s /etc/nginx/certs/privkey.pem ]; then
  cp /etc/nginx/certs/fullchain.pem /etc/nginx/ssl/solist.crt
  cp /etc/nginx/certs/privkey.pem   /etc/nginx/ssl/solist.key
  echo "[solist] TLS: usando certificado montado em /etc/nginx/certs"
elif [ ! -s /etc/nginx/ssl/solist.crt ]; then
  openssl req -x509 -nodes -newkey rsa:2048 -days 825 \
    -subj "/CN=${SOLIST_TLS_CN}/O=Solist/OU=Laboratorio CT-12" \
    -addext "subjectAltName=${SOLIST_TLS_SAN}" \
    -keyout /etc/nginx/ssl/solist.key -out /etc/nginx/ssl/solist.crt >/dev/null 2>&1
  echo "[solist] TLS: certificado autoassinado gerado (CN=${SOLIST_TLS_CN})"
fi
EOF

COPY --from=client-build /src/client/dist /usr/share/nginx/html
EXPOSE 80 443
HEALTHCHECK --interval=15s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
