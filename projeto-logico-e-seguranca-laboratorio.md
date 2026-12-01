# Projeto Lógico e Segurança — Laboratório CT-12 (Sala 201)

> **Projeto:** Implantação da Plataforma Local **Solist** para o Grupo de Pesquisa **LEPEL-SE**  
> **Ambiente:** Laboratório de Informática CT-12 (Sala 201)  
> **Última Atualização:** 01/12/2026

---

## 1. Diagrama de Arquitetura de Rede em Três Camadas

A rede lógica do Laboratório CT-12 adota o modelo hierárquico em **três camadas** (**Core**, **Distribuição** e **Acesso**), com segmentação de tráfego por VLANs e zonas de segurança explícitas:

1. **Camada Core (Núcleo e Perímetro de Segurança):** Composta pelo **Roteador / Firewall NGFW**, conectado ao backbone externo via Fibra Óptica (porta SFP+). Executa NAT/PAT para saídas autorizadas, proteção de perímetro contra acessos externos não autorizados e entrega de DNS/NTP controlado.
2. **Camada de Distribuição (Agregação e Roteamento Inter-VLAN):** Composta pelo **Switch Layer 3 (Core/Distribuição)**. Realiza o roteamento em velocidade de cabo (*wire-speed*) entre as VLANs do laboratório, aplica **ACLs (Listas de Controle de Acesso)** internas, concentra os uplinks de **10 Gbps (Fibra SFP+)** dos 3 Switches de Acesso e conecta o **Servidor Físico do Solist** via **Link Aggregation (LACP — 2× 1 Gbps)**.
   * *Dimensionamento de Banda:* Durante uma oficina simultânea com 48 pesquisadores, o tráfego contínuo em tempo real (WebSockets) consome ~150 Kbps por estação (~7,2 Mbps totais). No início da atividade, o carregamento simultâneo dos arquivos estáticos do cliente (~15 MB por estação) gera rajadas (*bursts*) de até ~576 Mbps em 10 segundos. O enlace agregado de **2 Gbps (LACP)** no servidor + uplinks **10 Gbps** entre Distribuição e Acesso elimina qualquer gargalo nessas rajadas.
3. **Camada de Acesso (Conectividade dos Usuários):** Composta pelos **3 Switches Gerenciáveis Layer 2** (`SW-ACESSO-01`, `SW-ACESSO-02` e `SW-ACESSO-03 PoE+`), responsáveis pela atribuição de portas às VLANs (`802.1Q`), priorização de pacotes em tempo real (`QoS 802.1p`), segurança de porta (*Port Security* / *DHCP Snooping*) e alimentação elétrica PoE+ para o Access Point `WF01`.

### Diagrama Lógico e de Zonas de Segurança

```mermaid
graph TD
    WAN((Backbone Externo / Internet)) -->|Fibra Óptica OM3| FW[Camada Core<br/>Roteador / Firewall NGFW<br/>Zona Externa -> Interna]
    FW -->|Trunk 10G SFP+<br/>Inspeção L3/L7| DIST[Camada de Distribuição<br/>Switch L3 Agregação<br/>Roteamento Inter-VLAN + ACLs]

    subgraph ZONA_DMZ [VLAN 20 - Servidores / DMZ Local]
        SRV[Servidor Físico Solist 2U<br/>Ubuntu 24.04 + Docker<br/>NGINX 80/443 + Motor WS 8000<br/>10.12.20.10]
    end

    subgraph ZONA_MGMT [VLAN 10 - Gerência Restrita]
        ADM[Controladora Omada +<br/>Estação Técnica / SSH<br/>10.12.10.0/24]
    end

    DIST -->|LACP 2x 1Gbps| SRV
    DIST -->|Porta Gerência| ADM

    subgraph CAMADA_ACESSO [Camada de Acesso - VLAN 30 Usuários & VLAN 40 Wi-Fi]
        SW1[SW-ACESSO-01 24p<br/>1201 a 1216]
        SW2[SW-ACESSO-02 24p<br/>1217 a 1232]
        SW3[SW-ACESSO-03 24p PoE+<br/>1233 a 1248 + WF01]
    end

    DIST -->|Fibra 10G SFP+ Trunk| SW1
    DIST -->|Fibra 10G SFP+ Trunk| SW2
    DIST -->|Fibra 10G SFP+ Trunk| SW3

    SW1 --> PC1[Estações 1201–1216<br/>VLAN 30]
    SW2 --> PC2[Estações 1217–1232<br/>VLAN 30]
    SW3 --> PC3[Estações 1233–1248<br/>VLAN 30]
    SW3 -->|Cat6 PoE+| AP[Access Point WF01<br/>VLAN 40 Wi-Fi LEPEL]
```

### Imagens Versionadas (Cisco Packet Tracer)
* **Topologia Lógica (Packet Tracer):** ![Projeto Lógico Packet Tracer](./imagens/projeto-logico-ct12-2026-12-01.png) *(inserir imagem exportada do Packet Tracer)*
* **Diagrama de Segurança e Zonas:** ![Diagrama de Segurança](./imagens/diagrama-seguranca-ct12-2026-12-01.png) *(inserir diagrama de zonas/ACLs)*

---

## 2. Plano de Endereçamento IP (IPv4 / IPv6) e Alocação de VLANs

Utiliza-se o bloco privado IPv4 **`10.12.0.0/16`** (onde o segundo octeto `12` identifica o prédio CT-12 e o terceiro octeto identifica o ID da VLAN) e o prefixo IPv6 ULA **`fd00:c712::/48`** (com `/64` dedicado por VLAN):

| VLAN ID | Nome da VLAN | Sub-rede IPv4 | Prefixo IPv6 (ULA) | Gateway (SVI no Switch L3) | Finalidade e Dispositivos |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **10** | `VLAN_GERENCIA` | `10.12.10.0/24` | `fd00:c712:10::/64` | `10.12.10.1` / `fd00:c712:10::1` | Gerenciamento exclusivo dos Switches, Roteador, Controladora Omada, AP (`WF01`) e acesso SSH/Monitoramento do Servidor. |
| **20** | `VLAN_SERVIDORES` | `10.12.20.0/24` | `fd00:c712:20::/64` | `10.12.20.1` / `fd00:c712:20::1` | DMZ Local onde roda o **Servidor Físico do Solist** (Docker: NGINX, Motor em tempo real e Prometheus/Grafana). |
| **30** | `VLAN_USUARIOS` | `10.12.30.0/24` | `fd00:c712:30::/64` | `10.12.30.1` / `fd00:c712:30::1` | As **48 estações de trabalho** cabeadas do CT-12 (`1201–1248`), com DHCP dinâmico (`.50` a `.150`) e reserva estática para a coordenação (`1237` em `.37`). |
| **40** | `VLAN_WIFI` | `10.12.40.0/24` | `fd00:c712:40::/64` | `10.12.40.1` / `fd00:c712:40::1` | Rede sem fio (`SSID: LEPEL-Solist`) irradiada pelo AP `WF01` para notebooks/celulares em oficinas, isolada da rede administrativa. |
| **99** | `VLAN_BLACKHOLE` | *Não roteada* | *Não roteada* | *Sem Gateway* | VLAN nativa dos *trunks* e destino padrão de todas as portas físicas não utilizadas nos switches (mitiga ataques de *VLAN Hopping*). |

### Endereçamento Estático dos Ativos e Servidores

| Dispositivo | Interface / VLAN | IPv4 Estático | IPv6 Estático | Observação |
| :--- | :--- | :--- | :--- | :--- |
| **Roteador / Firewall (Borda)** | LAN / Transit | `10.12.0.1/30` | `fd00:c712:0::1/64` | Link ponto a ponto com Switch L3 (`10.12.0.2/30`). |
| **Switch Core/Dist L3** | SVI VLAN 10 | `10.12.10.2/24` | `fd00:c712:10::2/64` | Gateway das VLANs 10, 20, 30 e 40 (`.1` em cada rede). |
| **SW-ACESSO-01 / 02 / 03** | SVI VLAN 10 | `10.12.10.11` / `.12` / `.13` | `fd00:c712:10::11`..`13` | Gerência exclusivamente via SSH/HTTPS na VLAN 10. |
| **Controladora Omada** | VLAN 10 | `10.12.10.20/24` | `fd00:c712:10::20/64` | Gerenciamento centralizado dos Switches e AP `WF01`. |
| **Access Point (`WF01`)** | Gerência VLAN 10 | `10.12.10.21/24` | `fd00:c712:10::21/64` | Porta em modo Trunk (Gerência VLAN 10 + SSID VLAN 40). |
| **Servidor Físico Solist** | VLAN 20 (LACP) | `10.12.20.10/24` | `fd00:c712:20::10/64` | Nome DNS interno: `solist.lepel.local`. |
| **Mesa Coordenação (`1237`)** | VLAN 30 (Reserva) | `10.12.30.37/24` | `fd00:c712:30::37/64` | Reserva DHCP por MAC para o pesquisador/docente. |

---

## 3. Matriz de Fluxo de Tráfego e Regras de Firewall (ACLs)

A política de segurança adota o princípio do **privilégio mínimo** (*Default Deny*): apenas os fluxos explicitamente listados abaixo são autorizados entre as zonas.

| Regra | Origem | Destino | Protocolo / Porta | Ação | Finalidade Técnica |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **R01** | `VLAN 30` (Estações) e `VLAN 40` (Wi-Fi) | `10.12.20.10` (Servidor Solist) | `TCP 80, 443` | **ALLOW** | Acesso dos navegadores à interface web do Solist (NGINX redireciona HTTP `80` para HTTPS `443`). |
| **R02** | `VLAN 30` (Estações) e `VLAN 40` (Wi-Fi) | `10.12.20.10` (Servidor Solist) | `TCP 8000` | **ALLOW** | Comunicação bidirecional de baixa latência (WebSockets) durante as simulações interativas (ou tunelada via WSS na `443`). |
| **R03** | `VLAN 30` e `VLAN 40` | Gateway / Servidor DNS-DHCP | `UDP/TCP 53`, `UDP 67-68` | **ALLOW** | Obtenção automática de IP (DHCP) e resolução do domínio interno `solist.lepel.local` (DNS). |
| **R04** | `VLAN 10` (Gerência) | `VLAN 10`, `20`, `30`, `40` | `TCP 22`, `TCP 443`, `UDP 161`, `ICMP` | **ALLOW** | Administração via SSH (`22`), painéis web (`443`), telemetria SNMP (`161`) e diagnóstico (`ICMP`) pela equipe técnica. |
| **R05** | `VLAN 20` (Servidor Solist) | `WAN` (Internet) | `TCP 443`, `UDP 53`, `UDP 123` | **ALLOW** | Pull de imagens Docker, atualizações de segurança Ubuntu e sincronização de relógio (NTP) em janela de manutenção. |
| **R06** | `VLAN 30` (Estações) | `WAN` (Internet) | `TCP 80, 443`, `UDP 53` | **ALLOW** | Navegação acadêmica de pesquisa do LEPEL-SE (opcionalmente filtrável pelo firewall durante oficinas fechadas). |
| **R07** | `VLAN 30` e `VLAN 40` | `VLAN 10` (Gerência) | `ANY` | **DENY** | Impede que estudantes ou dispositivos visitantes acessem SSH, interfaces dos switches ou o firewall. |
| **R08** | `VLAN 40` (Wi-Fi) | `VLAN 30` (Estações CT-12) | `ANY` | **DENY** | Isolamento lateral (*Client Isolation*) impedindo que celulares/notebooks no Wi-Fi acessem os desktops fixos. |
| **R09** | `VLAN 30` e `VLAN 40` | `10.12.20.10` (Servidor Solist) | `TCP 22`, `TCP 3000/9090` | **DENY** | Bloqueia acesso de usuários comuns ao SSH e aos painéis internos de monitoramento (Grafana/Prometheus) do servidor. |
| **R10** | `WAN` (Externo) | `ANY` (Todas as VLANs) | `ANY` | **DENY** | Bloqueio padrão de entrada externa (o Solist opera com autonomia e privacidade 100% local na rede do laboratório). |

---

## 4. Arquitetura do Serviço de Software Livre (Ecossistema Open Source)

O servidor físico (`10.12.20.10`) executa uma arquitetura containerizada composta exclusivamente por software livre:

* **Sistema Operacional Host:** **Ubuntu Server 24.04 LTS** (kernel endurecido com `UFW` ativo, acesso SSH apenas por chave pública na VLAN 10 e atualizações de segurança automatizadas).
* **Camada de Virtualização/Orquestração:** **Docker Engine + Docker Compose**, garantindo isolamento de processos, reinício automático (`restart: unless-stopped`) e implantação reprodutível a partir do diretório `/iac`.
* **Proxy Reverso e Entrega Estática:** **NGINX** (Container 1), responsável por servir o frontend compilado em HTML5/Canvas/PixiJS com compressão Gzip/Brotli, gerenciar certificado TLS interno e realizar o proxy dos cabeçalhos `Upgrade: websocket` para o motor da aplicação.
* **Motor da Aplicação em Tempo Real (Solist):** Runtime **Bun** executando o código-fonte aberto do projeto **Suroi** adaptado em *white-label* para a identidade **Solist** (Container 2), utilizando `uWebSockets.js` em memória (arquitetura orientada a eventos sem necessidade de SGBD relacional no loop da simulação, assegurando latência `< 1 ms` na LAN).
* **Monitoramento e Observabilidade:** **Prometheus + Grafana** (Container 3) expondo métricas de uso de CPU, memória RAM, consumo de banda na interface LACP e estabilidade dos containers exclusivamente para a `VLAN 10` (Gerência).