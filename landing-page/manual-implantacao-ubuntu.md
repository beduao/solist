# 🐧 Manual de Implantação do Solist no Ubuntu

Este guia descreve o passo a passo completo para implantar o **Solist** em um servidor com **Ubuntu Server 24.04 LTS** (válido tanto para o servidor físico dedicado do Laboratório CT-12 quanto para a instância de validação na nuvem AWS).

---

## 1. Pré-requisitos de Hardware e Software

* **Sistema Operacional:** Ubuntu Server 22.04 LTS ou 24.04 LTS (64-bit).
* **Docker:** Docker Engine + **Docker Compose v2.23 ou superior** (necessário para suporte a `configs.content` no perfil de monitoramento).
* **Acesso:** Usuário com privilégios `sudo` e acesso ao terminal local ou via SSH.
* **Recursos Mínimos (Teste / Nuvem):** 2 vCPUs, 2 GB de RAM (ou 1 GB de RAM + 2 GB de Swap) e 20 GB de disco.
* **Recursos Recomendados (Produção CT-12):** 6 a 8 núcleos, 32 GB de RAM ECC, SSD em RAID 1 e interface Ethernet Gigabit.
* **Portas Necessárias:** `80/TCP` (HTTP + WebSocket via NGINX), `443/TCP` (HTTPS opcional), `8000/TCP` (API/diagnóstico do motor) e `22/TCP` (SSH administrativo).

---

## 2. Passo 1 — Atualizar o Sistema e Configurar Swap (Opcional para Servidores Menores)

Atualize os repositórios e pacotes essenciais do Ubuntu:

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y ca-certificates curl git ufw netcat-openbsd
```

> **Importante para ambientes com 1 GB ou 2 GB de RAM (ex.: validação na AWS):** Crie um arquivo de memória **Swap de 2 GB** para evitar encerramento por falta de memória (*OOM Kill*) durante a compilação inicial dos arquivos do cliente:

```bash
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-solist.conf && sudo sysctl --system
free -h
```

---

## 3. Passo 2 — Instalar Docker Engine e Docker Compose

Instale o Docker a partir do repositório oficial para garantir suporte ao **Docker Compose v2.23+**:

```bash
# Adiciona a chave GPG oficial do Docker
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Adiciona o repositório oficial ao APT
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Instala o Docker Engine e o plugin Docker Compose
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Permite executar comandos docker sem sudo (o newgrp aplica o grupo na hora, sem reabrir o terminal)
sudo usermod -aG docker $USER
newgrp docker
```

Verifique se a instalação foi concluída corretamente (confirme Compose `>= 2.23`):

```bash
docker --version
docker compose version
```

---

## 4. Passo 3 — Configurar o Firewall Local do Ubuntu (UFW)

Ative o firewall local liberando exclusivamente as portas necessárias à operação do **Solist** e à administração técnica:

```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp comment 'SSH Gerencia'
sudo ufw allow 80/tcp comment 'Solist HTTP/WS (NGINX)'
sudo ufw allow 443/tcp comment 'Solist HTTPS/WSS (NGINX)'
sudo ufw allow 8000/tcp comment 'Solist API/Diagnostico'
sudo ufw --force enable   # --force evita a pergunta (y/n) em sessões SSH; na AWS este passo é opcional (o Security Group já filtra)
sudo ufw status verbose
```

> **Nota Importante sobre Docker e UFW:** Portas publicadas pelo Docker (`ports:`) inserem regras diretamente no `iptables` e **contornam o UFW**. Portanto, a filtragem efetiva de rede é garantida pelo **Security Group** na AWS (ambiente de validação) e pelas **ACLs do Switch L3 / Firewall de Borda** combinadas com `SOLIST_BIND_IP=10.12.20.10` no arquivo `.env` no Laboratório CT-12.

---

## 5. Passo 4 — Baixar o Projeto e Subir a Aplicação com Docker

Clone o repositório oficial do projeto e entre no diretório `/iac`, onde estão os manifestos de automação (`Dockerfile`, `docker-compose.yml`, `nginx/default.conf` e `scripts/apply-whitelabel.sh`):

```bash
git clone https://github.com/DCOMP-UFS/lab-redes-turma1-2026-2-repo-beduao.git
cd lab-redes-turma1-2026-2-repo-beduao/iac
```

Copie o arquivo de variáveis de exemplo. Os valores padrão funcionam **sem edição** tanto na AWS quanto no CT-12 (`SOLIST_PUBLIC_HOST=auto`), mas você pode editar o `.env` para ajustar capacidade (`SOLIST_MAX_GAMES`), `SOLIST_BIND_IP` ou HTTPS:

```bash
cp .env.example .env
nano .env
```

Inicie a construção da imagem e suba os serviços em segundo plano:

```bash
docker compose up -d --build
```

Acompanhe o carregamento inicial até os containers ficarem saudáveis (`healthy`):

```bash
docker compose logs -f
```

*(Pressione `Ctrl + C` para sair da visualização de logs sem encerrar o serviço).*

---

## 6. Comandos de Operação e Manutenção Diária

| Ação | Comando (dentro da pasta `solist/iac`) |
| :--- | :--- |
| **Verificar status dos containers** | `docker compose ps` |
| **Reiniciar o serviço do Solist** | `docker compose restart` |
| **Parar todos os containers** | `docker compose down` |
| **Subir com monitoramento (Prometheus/Grafana)** | `docker compose --profile monitoring up -d` |
| **Visualizar consumo de CPU e RAM** | `docker stats --no-stream` |
| **Reconstruir após alteração de código/.env de build** | `docker compose up -d --build --force-recreate` |