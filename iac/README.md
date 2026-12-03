# `/iac` — Infraestrutura como Código do Solist

> **Solist** — *Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica*  
> **Responsável Técnica:** Beatriz Oliveira Eduão · **Cliente:** Grupo de pesquisa da área de Educação (teoria marxista e pedagogia socialista)  
> **Base open-source:** Suroi (GPL-3.0), commit `bdea057` (v0.30.5, 01/12/2026), com white-label aplicado no build.

Esta pasta sobe o Solist de forma **idêntica** em dois cenários, mudando apenas o arquivo `.env`:

| Cenário | Máquina | Endereço de acesso |
|---|---|---|
| **Test Drive** (validação) | AWS EC2 Ubuntu 24.04 — `t3.small` (2 vCPU/2 GB) ou `t3.micro` (1 GB) + 2 GB de swap | `http://<IP-público-da-EC2>` |
| **Produção** (Laboratório CT-12, Sala 201) | Servidor físico no Rack 32U, VLAN 20, LACP 2 Gbps | `http://10.12.20.10` ou `http://solist.ct12.local` |

---

## 1. Conteúdo da pasta

```text
iac/
├── Dockerfile                  # multi-stage: gera as imagens do solist-app e do solist-nginx
├── docker-compose.yml          # serviços, portas, healthchecks, perfil "monitoring"
├── .env.example                # todas as variáveis de implantação (copiar para .env)
├── nginx/
│   ├── default.conf            # proxy reverso + WebSocket + gzip + TLS opcional (template)
│   └── certs/                  # (opcional) fullchain.pem + privkey.pem para HTTPS
└── scripts/
    └── apply-whitelabel.sh     # aplica a identidade Solist sobre o código do Suroi no build
```

---

## 2. Arquitetura dos containers

```text
                    Navegadores (48 estações 1201–1248 · Wi-Fi WF01 · internet na AWS)
                                         │
              ┌──────────────────────────┼──────────────────────────────┐
              │ :80 / :443                                     :8000    │
              ▼                                                  │      │
   ┌──────────────────────┐   /api/*, /team  ──────────────┐   │      │
   │    solist-nginx      │                                ▼   ▼      │
   │  NGINX 1.28 (alpine) │   /game/N/play  ───────►  ┌────────────────────┐
   │  • frontend estático │   (WebSocket)              │    solist-app      │
   │  • proxy HTTP + WS   │                            │  Bun 1.3 (slim)    │
   │  • gzip / TLS        │                            │  :8000  API + WS   │
   └──────────────────────┘                            │  :8001…800N partidas│
                                                       └────────────────────┘
                       rede Docker interna: solist-net
```

| Container | Imagem (alvo do Dockerfile) | Portas no host | Função |
|---|---|---|---|
| `solist-nginx` | `solist/web` (`target: web`) | `80:80`, `443:443` | Entrega o cliente compilado (HTML5 Canvas/PixiJS) e faz proxy de HTTP e WebSocket para o motor. |
| `solist-app` | `solist/app` (`target: app`) | `8000:8000` | Motor em tempo real (Bun). Porta 8000 = API (`/api/serverInfo`, `/api/getGame`) + WebSocket de equipes (`/team`). Cada partida roda num processo próprio na porta interna `8000+N`. |

Ambos usam `restart: unless-stopped`, healthcheck e rotação de logs (3 × 10 MB).

### 2.1 Como o WebSocket chega ao motor

O cliente **não** tem IP fixo no código. O white-label reescreve `client/src/scripts/config.ts` para:

```ts
mainAddress: `${window.location.protocol}//${window.location.host}`,
gameAddress: `${window.location.protocol === "https:" ? "wss" : "ws"}://${window.location.host}/game/<gameID>`,
offset: 1
```

Assim, o navegador usa **o mesmo endereço que digitou** (IP da EC2, `10.12.20.10` ou `solist.ct12.local`), e todas as conexões passam pelas portas 80/443:

| Rota (pelo NGINX) | Destino | Protocolo |
|---|---|---|
| `/` | arquivos estáticos | HTTP |
| `/api/serverInfo`, `/api/getGame` | `solist-app:8000` | HTTP |
| `/team` | `solist-app:8000` | WebSocket (duo/squad) |
| `/game/1/play`, `/game/2/play`… | `solist-app:8001`, `8002`… | WebSocket (partida) — `101 Switching Protocols` |
| `/healthz` | NGINX | HTTP 200 (healthcheck) |

A porta **8000** continua publicada no host (contrato do projeto lógico e teste `nc -zv <IP> 8000`), mas o navegador não depende dela. As portas `8001…800N` ficam só na rede interna do Docker.

O NGINX resolve `solist-app` pelo DNS interno do Docker a cada 10 s; por isso ele sobe mesmo se o motor ainda estiver iniciando e reconecta sozinho após `docker restart solist-app`.

---

## 3. Variáveis do `.env`

`cp .env.example .env` — **os valores padrão funcionam sem edição nos dois cenários.** Variáveis marcadas como *build* só valem após `docker compose up -d --build`.

| Variável | Padrão | Quando mudar |
|---|---|---|
| `SOLIST_PUBLIC_HOST` *(build)* | `auto` | `auto` = o navegador usa o host da página (recomendado). Para fixar: `10.12.20.10`, `solist.ct12.local` ou o IP público da EC2. **Nunca** `127.0.0.1`/`localhost`. |
| `SOLIST_PUBLIC_SCHEME` *(build)* | `http` | `https` se fixar o host e servir só por TLS. |
| `SOLIST_SERVER_NAME` | `_` | CT-12: `solist.ct12.local 10.12.20.10`. |
| `SOLIST_BIND_IP` | `0.0.0.0` | CT-12: `10.12.20.10` para publicar 80/443/8000 só na interface da VLAN 20. |
| `SOLIST_FORCE_HTTPS` | `false` | `true` redireciona 80 → 443 (o roteiro de testes usa HTTP, então mantenha `false` na demo). |
| `SOLIST_TLS_CN`, `SOLIST_TLS_SAN` | `solist.ct12.local`, `DNS:solist.ct12.local,IP:10.12.20.10` | Dados do certificado autoassinado (quando não há certificado montado). |
| `SOLIST_REGION_NAME` *(build)* | `Laboratório CT-12` | Nome no seletor de servidor da tela inicial. |
| `SOLIST_ORG_NAME` *(build)* | `Laboratório CT-12` | Autor da notícia de boas-vindas e texto das metatags. |
| `SOLIST_DEFAULT_LANGUAGE` *(build)* | `br` | Idioma inicial da interface (`br` = português do Brasil). |
| `SOLIST_SOURCE_URL` *(build)* | `https://github.com/DCOMP-UFS/lab-redes-turma1-2026-2-repo-beduao` | Link “código-fonte (GPL-3.0)” do rodapé. |
| `SOLIST_MAX_GAMES` | `2` | Partidas simultâneas (≈100 MB de RAM cada). AWS: 1–2 · CT-12: 4–5. |
| `SOLIST_MAX_PLAYERS_PER_GAME` | `80` | 48 estações + Wi-Fi cabem numa partida. |
| `SOLIST_TEAM_MODE` / `SOLIST_MAP` | `solo` / `normal` | `duo`, `squad`; mapas em `server/src/data/maps.ts`. |
| `SOLIST_MAX_CONN_PER_IP` | *(vazio)* | Limite de conexões por IP. Deixe vazio se vários alunos saírem pelo mesmo NAT. |
| `SUROI_REPO`, `SUROI_REF` *(build)* | repositório oficial, commit `bdea057…` | Para atualizar a base: troque o SHA/tag e reconstrua. |
| `SPRITESHEET_SPEED` *(build)* | `fast` | `slow` só no servidor do CT-12 (ver §5). |
| `MONITORING_BIND_IP`, `GRAFANA_ADMIN_*`, `PROMETHEUS_RETENTION` | `127.0.0.1`, `admin`/`troque-esta-senha`, `15d` | Perfil de monitoramento (§8). **Troque a senha.** |

---

## 4. White-label Solist (`scripts/apply-whitelabel.sh`)

Executado no estágio `source` do Dockerfile, **antes** do build do Vite. O build falha se alguma validação essencial não passar.

1. **Logotipos:** gera `solist_logo.svg` (horizontal) e `solist_mark.svg` (símbolo) e sobrescreve, **com os mesmos nomes de arquivo**, todos os logos e favicons originais (inclusive os logos sazonais trocados em tempo de execução e o emote do logo). Nenhuma referência no código precisa mudar.
2. **Favicons PNG/ICO** regenerados a partir do SVG (`rsvg-convert` + ImageMagick).
3. **Textos:** `<title>` = `Solist — Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica`; metatags, `manifest.json`, páginas auxiliares, traduções (`*.hjson`) e mensagens da interface passam a dizer “Solist”.
4. **Oculta** botões de redes sociais, doação, “parceiros”, contato e os destaques de YouTube/Twitch do projeto original; adiciona no rodapé o link **“Solist · software livre (GPL-3.0) · código-fonte”**.
5. **Notícias:** o painel lateral mostra uma publicação de boas-vindas do Solist.
6. **Endereço do servidor:** reescreve `config.ts` (§2.1), o rótulo da região e o idioma padrão.

**O que não é alterado:** identificadores internos (ex.: `suroi_logo` como ID de emote), protocolo de rede, chaves de `localStorage` e mecânicas do jogo — por isso os assets da partida continuam funcionando.

> **Licença (GPL-3.0):** o white-label troca a marca visível, mas o Solist continua sendo uma obra derivada do Suroi. Mantenha o arquivo `LICENSE` e os créditos no seu repositório e o link de código-fonte no rodapé. O JavaScript entregue aos navegadores conta como distribuição, então o código modificado precisa ficar disponível.

Para trocar a arte, edite os blocos SVG no início do script (seção 1) e reconstrua.

---

## 5. Build multi-stage e consumo de memória

| Estágio | Base | O que faz |
|---|---|---|
| `source` | `oven/bun:1.3` | `git fetch` do commit fixado + `apply-whitelabel.sh` |
| `client-build` | `oven/bun:1.3` | `bun install --frozen-lockfile` + `vite build` + pré-compressão `.gz` |
| `app` (final) | `oven/bun:1.3-slim` | só `server/` + `common/` + 1 dependência (`croner`), usuário sem privilégio `bun` |
| `web` (final) | `nginx:1.28-alpine` | `dist/` do cliente + `default.conf` + TLS autoassinado opcional |

O alvo `app` **não depende** do build do cliente, então o Vite roda uma única vez.

**Medições no commit fixado (2 vCPU):**

| Configuração do build do cliente | Tempo | Pico de RAM |
|---|---|---|
| Original do upstream (spritesheets `slow` + sourcemaps) | ~10 min | ~2,3 GB → OOM numa EC2 de 2 GB sem swap |
| **Solist (`fast`, sem sourcemaps, Bun `--smol` + teto de heap)** | **~15–40 s** | **~1,4 GB** |

Em execução (1 partida ociosa): `solist-app` ≈ 110 MB · `solist-nginx` ≈ 5 MB.

No servidor do CT-12 (32 GB), `SPRITESHEET_SPEED=slow` gera atlas de sprites com empacotamento ideal.

---

## 6. Checklist rápido — AWS EC2 (Test Drive)

### 6.1 Instância
- AMI **Ubuntu Server 24.04 LTS (x86_64)** · `t3.small` (recomendado) ou `t3.micro` · disco **gp3 de 20 GB**.
- Associe um **Elastic IP** se quiser um endereço fixo para o link do Manual Executivo. Sem ele, o IP muda a cada *stop/start*. Com `SOLIST_PUBLIC_HOST=auto` **não é preciso reconstruir** quando o IP muda.
- Para economizar os créditos do plano de estudante, **pare (Stop) a instância** quando a demo terminar.

### 6.2 Security Group (entrada)

| Tipo | Porta | Origem | Motivo |
|---|---|---|---|
| SSH | 22/TCP | **Meu IP** (nunca `0.0.0.0/0`) | administração |
| HTTP | 80/TCP | `0.0.0.0/0` (ou a faixa da faculdade) | interface + WebSockets do Solist |
| HTTPS | 443/TCP | `0.0.0.0/0` | HTTPS opcional |
| TCP personalizado | 8000/TCP | `0.0.0.0/0` | motor/API (teste `nc -zv`) |
| ICMP – Echo Request | — | **Meu IP** | teste de latência com `ping` |

**Não** abra 3000 (Grafana) nem 9090 (Prometheus). Saída: liberar tudo (padrão).

### 6.3 Swap de 2 GB (obrigatório na `t3.micro`, recomendado na `t3.small`)
```bash
sudo fallocate -l 2G /swapfile && sudo chmod 600 /swapfile
sudo mkswap /swapfile && sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-solist.conf && sudo sysctl --system
free -h
```

### 6.4 Docker + subida
Instale Docker Engine + Compose v2 pelo repositório oficial (passo 2 do [manual de implantação no Ubuntu](../landing-page/manual-implantacao-ubuntu.md)). O Compose precisa ser **≥ 2.23** (o arquivo usa `configs.content` no perfil de monitoramento). Confira com `docker compose version`.

```bash
git clone https://github.com/DCOMP-UFS/lab-redes-turma1-2026-2-repo-beduao.git
cd lab-redes-turma1-2026-2-repo-beduao/iac
cp .env.example .env
docker compose up -d --build          # 1º build: alguns minutos (baixa imagens + compila o cliente)
docker compose ps
```

> **Firewall:** portas publicadas pelo Docker **não passam pelas regras do UFW** (o Docker escreve direto no iptables). Na AWS quem filtra é o Security Group. No CT-12, quem filtra são as ACLs do Switch L3/firewall e o `SOLIST_BIND_IP`.

---

## 7. Produção — Laboratório CT-12 (servidor `10.12.20.10`)

1. **Rede (netplan com LACP 802.3ad):** exemplo em `/etc/netplan/01-solist.yaml` (troque os nomes das interfaces):
   ```yaml
   network:
     version: 2
     ethernets:
       enp1s0f0: {}
       enp1s0f1: {}
     bonds:
       bond0:
         interfaces: [enp1s0f0, enp1s0f1]
         parameters: { mode: 802.3ad, lacp-rate: fast, transmit-hash-policy: layer3+4, mii-monitor-interval: 100 }
         addresses: [10.12.20.10/24, "fd00:c712:20::10/64"]
         routes: [{ to: default, via: 10.12.20.1 }]
         nameservers: { addresses: [10.12.20.1], search: [ct12.local] }
   ```
   `sudo netplan apply`. No Switch L3, crie o port-channel LACP correspondente na VLAN 20 (access) e o registro DNS `solist.ct12.local → 10.12.20.10`.
2. **`.env` sugerido:**
   ```dotenv
   SOLIST_SERVER_NAME=solist.ct12.local 10.12.20.10
   SOLIST_BIND_IP=10.12.20.10
   SOLIST_MAX_GAMES=4
   SPRITESHEET_SPEED=slow
   ```
3. `docker compose up -d --build` e rode o roteiro do §9 a partir de uma estação da VLAN 30 e de um dispositivo no Wi-Fi (VLAN 40).
4. **Autonomia offline:** depois do primeiro build, as imagens ficam no disco local. Reinícios (`docker compose up -d`, reboot do servidor) **não precisam de internet**. Só um novo `--build` precisa (regra R05: GitHub, Docker Hub, npm).
5. **HTTPS interno (opcional):** coloque `fullchain.pem` e `privkey.pem` (emitidos pela CA interna) em `iac/nginx/certs/` e rode `docker compose restart solist-nginx`. Sem eles, a porta 443 sobe com um certificado autoassinado (o navegador mostra um aviso). Com `SOLIST_FORCE_HTTPS=true`, o HTTP passa a redirecionar para HTTPS e os WebSockets viram `wss://` automaticamente.

---

## 8. Monitoramento (opcional — perfil `monitoring`)

```bash
docker compose --profile monitoring up -d     # Prometheus :9090, Grafana :3000, node-exporter, nginx-exporter
docker compose --profile monitoring down      # derruba tudo, inclusive o monitoramento
```

- Não sobe no `docker compose up -d` padrão, então não consome RAM na demo da AWS (~300 MB extras quando ativo).
- Métricas: CPU/RAM/disco/tráfego das interfaces (inclusive `bond0`) via node-exporter e conexões ativas do NGINX (inclui WebSockets) via `stub_status`.
- **Acesso restrito à VLAN 10:** por padrão as portas ficam em `127.0.0.1` do servidor. A partir de uma estação da gerência:
  ```bash
  ssh -L 3000:127.0.0.1:3000 -L 9090:127.0.0.1:9090 admin@10.12.20.10
  # abrir http://localhost:3000 na estação técnica
  ```
  Se o servidor tiver um IP de gerência roteado só para a VLAN 10, use-o em `MONITORING_BIND_IP`. As regras R04/R09 do projeto lógico completam o isolamento.

---

## 9. Roteiro de testes ([`landing-page/como-testar.md`](../landing-page/como-testar.md))

Substitua `<IP>` pelo IP público da EC2, `10.12.20.10` ou `solist.ct12.local`.

| # | Comando | Resultado esperado |
|---|---|---|
| 1 | `cd ~/lab-redes-turma1-2026-2-repo-beduao/iac && cp .env.example .env && docker compose up -d --build` | termina com `solist-app Healthy` e `solist-nginx Started` |
| 2 | `docker compose ps` | `solist-app` e `solist-nginx` em `Up … (healthy)` |
| 3 | `curl -I http://<IP>` | `HTTP/1.1 200 OK` |
| 4 | `curl -s http://<IP> \| grep -i "<title>"` | `<title>Solist — Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica</title>` |
| 5 | `nc -zv <IP> 8000` | `Connection to <IP> 8000 port [tcp/*] succeeded!` |
| 6 | `curl -i http://<IP>:8000/api/serverInfo` | `HTTP/1.1 200 OK` + JSON `{"protocolVersion":77,"playerCount":0,"teamMode":1,"mode":"normal"}` |
| 7 | `docker restart solist-app` | volta para `healthy` em ~10 s; o NGINX reconecta sozinho |
| 8 | abrir `http://<IP>` em 2 abas → **Jogar Solo** nas duas | DevTools → Network → WS: `ws://<IP>/game/1/play` com **`101 Switching Protocols`**; os dois jogadores aparecem na mesma partida |

Extras úteis:
```bash
curl -s http://<IP>/api/serverInfo          # mesma API passando pelo NGINX
curl -i -N -H "Connection: Upgrade" -H "Upgrade: websocket" \
     -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==" \
     http://<IP>/game/1/play                 # deve responder 101 Switching Protocols
curl -skI https://<IP>                      # HTTPS (autoassinado) respondendo
```

---

## 10. Operação e solução de problemas

| Situação | Ação |
|---|---|
| Ver logs | `docker compose logs -f solist-app` / `solist-nginx` |
| Consumo | `docker stats --no-stream` |
| Mudou variável de runtime (`SOLIST_MAX_GAMES`, `SOLIST_SERVER_NAME`…) | `docker compose up -d` |
| Mudou variável *build* ou o script de white-label | `docker compose up -d --build` |
| Editou `nginx/default.conf` | `docker compose restart solist-nginx` |
| Build morto por falta de memória (`exit code: 137`) | confirme o swap (`free -h`) e mantenha `SPRITESHEET_SPEED=fast` |
| Tela inicial abre, mas “Jogar” não conecta | Security Group/ACL liberando 80; testar o `curl … /game/1/play` acima; não fixar `SOLIST_PUBLIC_HOST` com IP antigo |
| `502` em `/game/2/play` | normal: só existe a partida 2 quando a 1 lota ou está em andamento (o motor cria sob demanda até `SOLIST_MAX_GAMES`) |
| Atualizar a versão do Suroi | trocar `SUROI_REF` (SHA/tag), `docker compose up -d --build` e refazer o §9. Se a estrutura do Suroi mudar, o `apply-whitelabel.sh` **aborta o build** com uma mensagem indicando o que não encontrou |
