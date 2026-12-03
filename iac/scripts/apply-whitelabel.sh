#!/usr/bin/env bash
# =============================================================================
#  Solist — apply-whitelabel.sh
#  Aplica a identidade visual "Solist" sobre o código-fonte do Suroi ANTES do
#  build do cliente (Vite). Chamado pelo iac/Dockerfile (estágio "source").
#
#  O que o script faz (nesta ordem):
#    1. Gera os logotipos Solist (SVG) e sobrescreve, com os MESMOS nomes de
#       arquivo, todos os logos/favicons originais — assim qualquer referência
#       no HTML, no CSS ou no TypeScript (inclusive os logos sazonais trocados
#       em tempo de execução) passa a exibir a marca Solist sem quebrar nada.
#    2. Regenera os favicons PNG/ICO a partir do SVG (rsvg-convert/ImageMagick).
#    3. Reescreve <title>, metatags, manifest e textos visíveis (HTML, traduções,
#       mensagens da interface) trocando o nome original por "Solist".
#    4. Oculta botões de redes sociais/doação/contato do projeto original e
#       adiciona um link discreto para o código-fonte (exigência da GPL-3.0).
#    5. Substitui o painel de notícias por uma publicação de boas-vindas Solist.
#    6. Reescreve client/src/scripts/config.ts para que o navegador descubra o
#       endereço do servidor sozinho (sem 127.0.0.1/localhost fixo no cliente).
#    7. Valida o resultado e ABORTA o build se algo essencial falhar.
#
#  Não altera: identificadores internos (idString de itens/emotes), protocolo
#  de rede, chaves de localStorage, nomes de pacotes ou o motor do jogo.
#
#  Uso:  SOLIST_SRC_DIR=/src ./apply-whitelabel.sh
# =============================================================================
set -Eeuo pipefail

# ----------------------------------------------------------------- parâmetros
SRC_DIR="${SOLIST_SRC_DIR:-/src}"
BRAND="${SOLIST_BRAND_NAME:-Solist}"
TAGLINE="${SOLIST_TAGLINE:-Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica}"
ORG="${SOLIST_ORG_NAME:-Laboratório CT-12}"
PUBLIC_HOST="${SOLIST_PUBLIC_HOST:-auto}"
PUBLIC_SCHEME="${SOLIST_PUBLIC_SCHEME:-http}"
REGION_NAME="${SOLIST_REGION_NAME:-Servidor Local Solist}"
SOURCE_URL="${SOLIST_SOURCE_URL:-https://github.com/DCOMP-UFS/lab-redes-turma1-2026-2-repo-beduao}"
DEFAULT_LANG="${SOLIST_DEFAULT_LANGUAGE:-br}"   # br = Português (Brasil); en, es...

CLIENT="$SRC_DIR/client"
PUB="$CLIENT/public"
LOGOS="$PUB/img/logos"
BRAND_UPPER="$(printf '%s' "$BRAND" | tr '[:lower:]' '[:upper:]')"

log()  { printf '\033[1;35m[white-label]\033[0m %s\n' "$*"; }
fail() { printf '\033[1;31m[white-label] ERRO:\033[0m %s\n' "$*" >&2; exit 1; }

[[ -f "$CLIENT/index.html" ]] || fail "client/index.html não encontrado em $SRC_DIR (estrutura do Suroi mudou?)"
[[ -d "$LOGOS" ]]             || fail "pasta $LOGOS não encontrada (estrutura do Suroi mudou?)"
command -v perl >/dev/null    || fail "perl é necessário para as substituições de texto"

# Exporta para os one-liners perl lerem via %ENV (evita problemas de escape
# com acentos, barras e aspas nos valores vindos do .env).
export BRAND BRAND_UPPER TAGLINE ORG PUBLIC_HOST PUBLIC_SCHEME REGION_NAME SOURCE_URL DEFAULT_LANG

# ============================================================================
# 1. Logotipos Solist (SVG gerado aqui mesmo — sem dependência de arquivos externos)
# ============================================================================
log "1/7 Gerando logotipos ${BRAND}..."

# Raios do "sol" (Sol-ist): 12 raios gerados por rotação.
RAYS=""
for a in 0 30 60 90 120 150 180 210 240 270 300 330; do
  RAYS+="<polygon points=\"48,5 53.5,20 42.5,20\" transform=\"rotate($a 48 48)\"/>"
done

# Marca (símbolo quadrado) — usada em favicon, loader e emote.
MARK_INNER="<circle cx=\"48\" cy=\"48\" r=\"46\" fill=\"#1d1b22\"/>\
<g fill=\"#ff8a3d\">${RAYS}</g>\
<circle cx=\"48\" cy=\"48\" r=\"24\" fill=\"#d7263d\" stroke=\"#1d1b22\" stroke-width=\"3\"/>\
<path d=\"M57.5 38.5c-2.2-3.3-5.6-5-9.9-5-6 0-10 3.1-10 7.6 0 4.2 3.1 6.3 9 7.6 4.3.9 5.7 1.8 5.7 3.5 0 1.9-1.9 3.1-4.9 3.1-3.3 0-5.8-1.4-7.6-4.1l-4.6 3.5c2.6 4 6.8 6.1 12.1 6.1 6.6 0 10.9-3.3 10.9-8.4 0-4.4-3-6.5-9.4-7.9-3.8-.8-5.2-1.6-5.2-3.1 0-1.6 1.6-2.7 4.1-2.7 2.5 0 4.4 1 5.8 3.1z\" fill=\"#fff\"/>"

cat > "$LOGOS/solist_mark.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="96" height="96" viewBox="0 0 96 96">${MARK_INNER}</svg>
EOF

# Logotipo horizontal (mesma proporção ~3:1 do logo original da tela inicial).
cat > "$LOGOS/solist_logo.svg" <<EOF
<svg xmlns="http://www.w3.org/2000/svg" width="1110" height="353" viewBox="0 0 314 100">
  <defs>
    <filter id="sh" x="-10%" y="-10%" width="130%" height="140%">
      <feDropShadow dx="0" dy="2.5" stdDeviation="2" flood-color="#000" flood-opacity=".55"/>
    </filter>
  </defs>
  <g filter="url(#sh)">
    <g transform="translate(4 6) scale(.92)">${MARK_INNER}</g>
    <text x="102" y="64" fill="#ffffff" font-family="Montserrat, 'Segoe UI', 'DejaVu Sans', Arial, Helvetica, sans-serif"
          font-size="50" font-weight="800" textLength="188" lengthAdjust="spacingAndGlyphs">${BRAND_UPPER}</text>
    <text x="104" y="85" fill="#ffd8bf" font-family="'Segoe UI', 'DejaVu Sans', Arial, Helvetica, sans-serif"
          font-size="9.2" font-weight="600" textLength="198" lengthAdjust="spacingAndGlyphs">PRÁXIS PEDAGÓGICA · SOFTWARE LIVRE</text>
  </g>
</svg>
EOF

# Sobrescreve todos os logos originais mantendo os nomes de arquivo.
shopt -s nullglob
for f in "$LOGOS"/*.svg; do
  base="$(basename "$f")"
  case "$base" in
    solist_*) continue ;;
    *favicon*) cp "$LOGOS/solist_mark.svg" "$f" ;;
    *)         cp "$LOGOS/solist_logo.svg" "$f" ;;
  esac
done
# Emotes/ícones de jogo que exibem o logo original (mesmo nome de arquivo).
for f in "$PUB"/img/game/emotes/*suroi_logo*.svg; do
  sed -e 's/width="96" height="96"/width="84" height="84"/' "$LOGOS/solist_mark.svg" > "$f"
done

# ============================================================================
# 2. Favicons rasterizados (PNG + ICO)
# ============================================================================
log "2/7 Regenerando favicons PNG/ICO..."
if command -v rsvg-convert >/dev/null; then
  for f in "$LOGOS"/*favicon*.png; do
    size="$(basename "$f" | grep -oE '[0-9]+x[0-9]+' | cut -dx -f1 || true)"
    size="${size:-512}"
    rsvg-convert -w "$size" -h "$size" "$LOGOS/solist_mark.svg" -o "$f"
  done
  if [[ -f "$PUB/favicon.ico" ]]; then
    IM="$(command -v magick || command -v convert || true)"
    if [[ -n "$IM" ]]; then
      rsvg-convert -w 64 -h 64 "$LOGOS/solist_mark.svg" -o /tmp/solist_64.png
      "$IM" /tmp/solist_64.png -define icon:auto-resize=64,48,32,16 "$PUB/favicon.ico"
    else
      log "   (ImageMagick ausente: favicon.ico substituído pelo PNG 32x32)"
      rsvg-convert -w 32 -h 32 "$LOGOS/solist_mark.svg" -o "$PUB/favicon.ico"
    fi
  fi
else
  log "   AVISO: rsvg-convert ausente — favicons PNG originais foram REMOVIDOS do HTML."
  perl -0pi -e 's{<link[^>]*suroi_favicon_\d+x\d+\.png[^>]*>\s*}{}gs' "$CLIENT/index.html"
fi

# ============================================================================
# 3. Textos: <title>, metatags, manifest, HTML e traduções
# ============================================================================
log "3/7 Reescrevendo título, metatags e textos visíveis..."
INDEX="$CLIENT/index.html"

perl -0pi -e '
  my $t = "$ENV{BRAND} — $ENV{TAGLINE}";
  s{<title>.*?</title>}{<title>$t</title>}s;
  s{(<meta\s+(?:name|property)="(?:og:|twitter:)?title"\s+content=")[^"]*(")}{$1$t$2}g;
  s{(<meta\s+(?:name|property)="(?:og:|twitter:)?description"\s+content=")[^"]*(")}{$1$ENV{BRAND}: $ENV{TAGLINE}. Instalação local, livre e auditável ($ENV{ORG}).$2}gs;
  s{(<meta\s+property="og:site_name"\s+content=")[^"]*(")}{$1$ENV{BRAND}$2}g;
  s{<meta[^>]*apple-itunes-app[^>]*>\s*}{}g;
  s{<meta[^>]*property="og:(?:image|url)"[^>]*>\s*}{}gs;
  s{(<meta\s+(?:name|property)="(?:og:|twitter:)?(?:image|url)"\s+content=")https://suroi\.io[^"]*(")}{$1$2}g;
' "$INDEX"

# Substituição do nome em textos visíveis (palavra inteira, sensível a maiúsculas:
# "Suroi"/"SUROI"). Identificadores como SuroiSprite/suroi_logo NÃO são afetados.
mapfile -t TEXT_FILES < <(
  find "$CLIENT" -path "$CLIENT/node_modules" -prune -o -type f \( \
       -name '*.html' -o -name '*.hjson' -o -name 'manifest.json' -o -name '*.md' \) -print
  find "$CLIENT/src/scripts" -type f -name '*.ts'
)
perl -pi -e 's/\bSuroi\b/$ENV{BRAND}/g; s/\bSUROI\b/$ENV{BRAND_UPPER}/g' "${TEXT_FILES[@]}"

# Manifest PWA
if [[ -f "$PUB/manifest.json" ]]; then
  perl -0pi -e '
    s{("name"\s*:\s*")[^"]*(")}{$1$ENV{BRAND} — $ENV{TAGLINE}$2};
    s{("short_name"\s*:\s*")[^"]*(")}{$1$ENV{BRAND}$2};
    s{("description"\s*:\s*")[^"]*(")}{$1$ENV{TAGLINE}$2};
  ' "$PUB/manifest.json"
fi

# alt dos logos e loader (o loader usa um SVG embutido em data-URI no <style>)
perl -0pi -e 's{alt="[^"]*logo"}{alt="$ENV{BRAND} logo"}gi' "$INDEX"

# ============================================================================
# 4. Oculta links do projeto original + link de código-fonte (GPL-3.0)
# ============================================================================
log "4/7 Ocultando redes sociais/doação/contato originais e adicionando link GPL..."
WL_CSS='<style id="solist-whitelabel">
  /* Solist white-label */
  .loader{background-image:url("./img/logos/solist_mark.svg")!important;background-size:contain!important;background-repeat:no-repeat!important}
  #splash-socials,#splash-featured-people,.btn-kofi,.btn-wiki,.btn-social,#partners-link,#contact-link{display:none!important}
  #splash-partners{font-size:0!important}
  #splash-partners>*{font-size:16px}
  #splash-partners .solist-gpl{margin-right:1.25rem}
</style>'
WL_LINK="<a class=\"solist-gpl\" href=\"${SOURCE_URL}\" target=\"_blank\" rel=\"noopener noreferrer\">${BRAND} · software livre (GPL-3.0) · código-fonte</a>"
export WL_CSS WL_LINK
perl -0pi -e 's{</head>}{$ENV{WL_CSS}\n</head>}' "$INDEX"
perl -0pi -e 's{(<div id="splash-partners">)}{$1\n        $ENV{WL_LINK}}' "$INDEX"
# Links mailto/sites do projeto original em todas as páginas HTML auxiliares
for f in "$CLIENT"/index.html "$CLIENT"/*/index.html; do
  perl -0pi -e 's{href="mailto:[^"]*suroi\.io[^"]*"}{href="$ENV{SOURCE_URL}"}g; s{href="https?://(?:[a-z]+\.)?suroi\.io[^"]*"}{href="$ENV{SOURCE_URL}"}g' "$f"
done

# ============================================================================
# 5. Painel de notícias -> publicação de boas-vindas Solist
# ============================================================================
log "5/7 Substituindo o painel de notícias..."
NEWS="$CLIENT/src/newsPosts"
if [[ -d "$NEWS" ]]; then
  find "$NEWS" -type f -name '*.md' -delete
  mkdir -p "$NEWS/solist"
  cat > "$NEWS/solist/v1.0.0.md" <<EOF
---
title: Bem-vindo(a) ao ${BRAND}
author: ${ORG}
date: $(date -u +"%B %-d, %Y")
---
O **${BRAND}** é a *${TAGLINE}*, hospedada no servidor do próprio laboratório (**${ORG}**) — sem anúncios, sem contas comerciais e sem coleta de dados por terceiros.

Na tela, a simulação expõe escassez, competição e individualismo como material de análise crítica; nos bastidores, a infraestrutura é coletiva, livre e auditável.
***
Software livre distribuído sob a licença GPL-3.0. Código-fonte: ${SOURCE_URL}
EOF
fi

# ============================================================================
# 6. Endereço do servidor no cliente (sem 127.0.0.1 / localhost fixo)
# ============================================================================
log "6/7 Configurando o endereço do servidor no cliente (SOLIST_PUBLIC_HOST=${PUBLIC_HOST})..."
CFG="$CLIENT/src/scripts/config.ts"
[[ -f "$CFG" ]] || fail "client/src/scripts/config.ts não encontrado (estrutura do Suroi mudou?)"

if [[ "$PUBLIC_HOST" == "auto" || -z "$PUBLIC_HOST" ]]; then
  # O navegador usa o mesmo host/porta/esquema pelo qual abriu a página.
  # Funciona igual com 10.12.20.10, solist.ct12.local ou o IP público da EC2.
  MAIN_EXPR='`${window.location.protocol}//${window.location.host}`'
  GAME_EXPR='`${window.location.protocol === "https:" ? "wss" : "ws"}://${window.location.host}/game/<gameID>`'
else
  [[ "$PUBLIC_SCHEME" == "https" ]] && WS_SCHEME="wss" || WS_SCHEME="ws"
  MAIN_EXPR="\"${PUBLIC_SCHEME}://${PUBLIC_HOST}\""
  GAME_EXPR="\"${WS_SCHEME}://${PUBLIC_HOST}/game/<gameID>\""
fi
export MAIN_EXPR GAME_EXPR

# Reescreve somente a região ativa (a primeira, não comentada) do objeto regions.
perl -0pi -e '
  my $n = 0;
  $n += s{mainAddress:\s*"http://(?:127\.0\.0\.1|localhost)[^"]*"}{mainAddress: $ENV{MAIN_EXPR}};
  $n += s{gameAddress:\s*"ws://(?:127\.0\.0\.1|localhost)[^"]*"}{gameAddress: $ENV{GAME_EXPR}};
  $n += s{(gameAddress:[^\n]*\n\s*offset:\s*)\d+}{${1}1};
  s{(\bname:\s*)"Local Server"}{$1"$ENV{REGION_NAME}"};
  die "config.ts: padrões mainAddress/gameAddress/offset não encontrados ($n/3)\n" unless $n == 3;
' "$CFG"

# Rótulo da região no seletor de servidor vem das traduções (chave region_dev)
perl -pi -e 's{^(\s*"?region_dev"?\s*:\s*).*$}{$1"$ENV{REGION_NAME}"}' "$CLIENT"/src/translations/*.hjson

# Idioma padrão da interface (o usuário ainda pode trocar em "Languages")
VARS="$CLIENT/src/scripts/console/variables.ts"
if [[ -f "$CLIENT/src/translations/${DEFAULT_LANG}.hjson" && -f "$VARS" ]]; then
  perl -pi -e 's{(\bcv_language:\s*)"en"}{$1"$ENV{DEFAULT_LANG}"}' "$VARS"
else
  log "   (idioma '${DEFAULT_LANG}' não encontrado; mantendo o padrão do Suroi)"
fi

# ============================================================================
# 7. Validações (falham o build se algo essencial não foi aplicado)
# ============================================================================
log "7/7 Validando..."
grep -qE "<title>${BRAND}[^<]*</title>" "$INDEX" || fail "<title> não contém ${BRAND}"
grep -q 'solist-whitelabel' "$INDEX"               || fail "CSS de white-label não injetado"
if sed -e 's#/\*.*\*/##' -e '/^\s*\/\//d' "$CFG" | grep -v '^\s*\*' | grep -qE '127\.0\.0\.1|localhost'; then
  fail "config.ts ainda contém 127.0.0.1/localhost ativo"
fi
grep -q 'offset: 1' "$CFG" || fail "offset da região não foi ajustado para 1"
grep -q "region_dev" "$CLIENT/src/translations/en.hjson" && \
  { grep -qF "\"region_dev\": \"${REGION_NAME}\"" "$CLIENT/src/translations/en.hjson" || fail "rótulo region_dev não atualizado"; }
LEFT="$(grep -c -E '\bSuroi\b' "$INDEX" || true)"
[[ "$LEFT" == "0" ]] || fail "ainda há $LEFT ocorrência(s) visíveis de 'Suroi' em index.html"

log "OK — identidade ${BRAND} aplicada. Região do cliente:"
grep -nE 'name:|mainAddress|gameAddress|offset' "$CFG" | grep -v '^\s*[0-9]*:\s*\*' | head -4 | sed 's/^/      /'
