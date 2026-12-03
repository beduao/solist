# 🧪 Como Testar o Software (Solist)

Este roteiro reúne os comandos básicos para validar, passo a passo, se a implantação do **Solist** no servidor Ubuntu está operacional, acessível na rede e respondendo corretamente em tempo real.

> **Dica:** Nos comandos abaixo, substitua `<IP_DO_SERVIDOR>` por `localhost` (se estiver testando direto no terminal do servidor), por `10.12.20.10` / `solist.ct12.local` (na rede interna do Laboratório CT-12) ou pelo **IP público da instância AWS**.

---

## Teste 0 — Subir o Solist

No servidor (ou na instância AWS), entre na pasta de automação, crie o arquivo de variáveis e construa/suba os containers:

```bash
cd lab-redes-turma1-2026-2-repo-beduao/iac
cp .env.example .env
docker compose up -d --build
```

**Resultado esperado:** ao final, o terminal mostra `Container solist-app Healthy` e `Container solist-nginx Started`. O primeiro build pode levar alguns minutos (download das imagens e compilação do cliente).

---

## Teste 1 — Validar Estado dos Containers (Docker)

Confirme que todos os containers da stack (`solist-app` e `solist-nginx`) estão no estado **`Up (healthy)`** e sem reinícios contínuos:

```bash
cd lab-redes-turma1-2026-2-repo-beduao/iac
docker compose ps
```

**Resultado esperado:** `solist-app` e `solist-nginx` listados com status `Up ... (healthy)` e portas mapeadas (`0.0.0.0:80->80/tcp`, `0.0.0.0:443->443/tcp`, `0.0.0.0:8000->8000/tcp`).

---

## Teste 2 — Inspecionar Logs de Inicialização do Motor

Verifique se o motor em tempo real e o proxy reverso iniciaram sem erros de compilação ou conflito de porta:

```bash
docker compose logs --tail=50
```

**Resultado esperado:** Ausência de mensagens `ERROR` ou `EADDRINUSE` e confirmação de que o `solist-app` carregou o `config.json` e o `solist-nginx` está escutando nas portas `80/443`.

---

## Teste 3 — Verificar Portas Abertas no Sistema Operacional

Confirme no kernel do Ubuntu que os sockets TCP das portas `80`, `443` e `8000` estão em estado `LISTEN`:

```bash
sudo ss -tulpn | grep -E ':80|:443|:8000'
```

**Resultado esperado:** Linhas contendo `LISTEN` vinculadas ao processo `docker-proxy` nas portas `80`, `443` e `8000`.

---

## Teste 4 — Testar Entrega da Interface Web (HTTP / NGINX)

Envie uma requisição HTTP simples para confirmar que o servidor responde com código **`200 OK`** (com o padrão `SOLIST_FORCE_HTTPS=false`) e entrega o título da marca **Solist**:

```bash
# Verifica o código de resposta HTTP
curl -I http://<IP_DO_SERVIDOR>

# Confirma o carregamento do HTML com a identidade Solist
curl -s http://<IP_DO_SERVIDOR> | grep -i "<title>"
```

**Resultado esperado:**
* Cabeçalho `HTTP/1.1 200 OK` *(ou `301 Moved Permanently` para HTTPS apenas caso `SOLIST_FORCE_HTTPS=true` esteja ativado no `.env`)*.
* Retorno da tag `<title>Solist — Plataforma Local de Simulação Socioeconômica e Práxis Pedagógica</title>`.

---

## Teste 5 — Testar Conectividade TCP e API de Status na Porta 8000

Valide se a porta da API está alcançável pela rede e se o endpoint `/api/serverInfo` responde corretamente tanto direto na porta `8000` quanto via proxy NGINX:

```bash
# Teste de conectividade TCP na porta 8000
nc -zv <IP_DO_SERVIDOR> 8000

# Teste de resposta direta da API na porta 8000
curl -i http://<IP_DO_SERVIDOR>:8000/api/serverInfo

# Teste da mesma API passando pelo proxy reverso NGINX (porta 80)
curl -s http://<IP_DO_SERVIDOR>/api/serverInfo
```

**Resultado esperado:**
* `nc` retorna `Connection to <IP_DO_SERVIDOR> 8000 port [tcp/*] succeeded!`.
* `curl` retorna `HTTP/1.1 200 OK` com payload JSON semelhante a:
  `{"protocolVersion":77,"playerCount":0,"teamMode":1,"mode":"normal"}`.

---

## Teste 6 — Verificar Latência e Consumo de Recursos

A partir de uma estação cliente na rede local (ou do próprio servidor), verifique a latência média e o consumo de CPU/memória durante o uso:

```bash
# Latência de rede (ICMP) até o servidor
ping -c 4 <IP_DO_SERVIDOR>

# Consumo de CPU, RAM e rede dos containers em tempo real
docker stats --no-stream
```

**Resultado esperado:** Na LAN do Laboratório CT-12, tempo médio de resposta inferior a **1 ms** (`0% packet loss`) e consumo estável dentro dos limites do host.

> **Na AWS:** o `ping` só responde se o Security Group tiver a regra **ICMP – Echo Request** liberada (ver `iac/README.md`, seção 6.2). Sem ela, o `ping` falha mesmo com o Solist funcionando.

---

## Teste 7 — Teste Funcional Ponta a Ponta (Navegador / Multiusuário)

1. Abra um navegador moderno (Chrome, Firefox ou Edge) em **duas estações ou duas abas simultâneas** e acesse `http://<IP_DO_SERVIDOR>`.
2. Verifique a identidade visual: a página deve exibir o nome e logotipo **Solist** em português, com a região **Laboratório CT-12** selecionada, sem exigir cadastro comercial.
3. Insira dois apelidos distintos (ex.: `Pesquisador_01` e `Pesquisador_02`) e clique em **Jogar Solo** nas duas abas.
4. Pressione `F12` → aba **Network (Rede)** → filtro **WS** e confirme que a conexão WebSocket está estabelecida em **`ws://<IP_DO_SERVIDOR>/game/1/play`** com status **`101 Switching Protocols`**.
5. Confirme que os dois participantes estão na **mesma partida**: o contador de jogadores vivos, no canto superior direito da tela, deve mostrar **2** nas duas abas. Pelo terminal, `curl -s http://<IP_DO_SERVIDOR>/api/serverInfo` deve retornar `"playerCount":2`.
6. Movimente o personagem com as teclas `W A S D` e o mouse. Como os participantes começam em pontos diferentes do mapa, um só aparece na tela do outro quando estiverem próximos — o que comprova a sincronização é o contador e a conexão WebSocket ativa.

---

## Teste 8 — Teste de Resiliência (Recuperação Automática)

Simule uma reinicialização inesperada do container do motor e confirme a recuperação automática e reconexão do NGINX:

```bash
docker restart solist-app
sleep 10
docker compose ps
```

**Resultado esperado:** Em cerca de 10 segundos, `solist-app` retorna ao estado `Up (healthy)` e o NGINX reconecta automaticamente ao recarregar a página no navegador.