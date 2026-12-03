# 🌐 Wiki Oficial — Solist (Plataforma Interativa Local)

> **Responsável Técnica:** Beatriz Oliveira Eduão  
> **Público-Alvo:** Grupo de Pesquisa nas Áreas de Teoria Marxista, Pedagogia Socialista, Arte, Cultura, Educação e Educação Física  
> **Ambiente de Implantação:** Ubuntu Server 24.04 LTS + Docker (Laboratório CT-12)  

---

## 1. Sobre o Solist

O **Solist** é uma plataforma interativa multiusuário de tempo real implantada localmente na infraestrutura do **Laboratório CT-12 (Sala 201)**, com suporte simultâneo às **48 estações de trabalho** da sala.

Concebida para dialogar com linhas de pesquisa voltadas a *Arte, Cultura, Educação e Teoria Crítica*, *Novas Pedagogias e Relações Político-Sociais*, *Psicologia Histórico-Cultural* e *Educação Física*, a solução transforma o laboratório em um espaço de vivência e análise crítica sobre a cultura digital a partir de um **paradoxo pedagógico central**:

* **Na experiência em tela (Objeto de Crítica):** A dinâmica interativa reproduz a escassez de recursos, a compressão espacial e a hipercompetição individualista, fornecendo material empírico imediato para debates críticos em sala.
* **Na infraestrutura de bastidores (Práxis Coletiva e Autonomia):** Todo o ecossistema roda sobre **Software Livre (GPL-3.0)**, hospedado localmente sem depender de grandes corporações, sem anúncios, sem coleta de dados dos participantes e com controle total da instituição.

---

## 2. Arquitetura Técnica do Software

Para operar com latência inferior a 1 ms na rede local do laboratório (`10.12.20.10` / `solist.ct12.local`), o **Solist** utiliza uma arquitetura modular containerizada composta integralmente por ferramentas livres:

| Camada | Tecnologia Open Source | Papel na Solução |
| :--- | :--- | :--- |
| **Sistema Operacional** | **Ubuntu Server 24.04 LTS** | Base estável, segura e padronizada do servidor físico (e da instância de validação na nuvem). |
| **Orquestração** | **Docker Engine + Docker Compose (v2.23+)** | Empacota e isola os serviços, garantindo implantação idêntica e reinício automático em caso de falha. |
| **Proxy Reverso e Web** | **NGINX** (`solist-nginx`) | Entrega a interface web (HTML5/Canvas) com compressão Gzip nas portas `80/443` e realiza o proxy reverso HTTP/WebSocket (`/api/*`, `/team` e `/game/<N>/play`). |
| **Motor de Tempo Real** | **Bun (`Bun.serve` / WebSockets nativos — Base Suroi GPL-3.0 adaptada em White-Label)** (`solist-app`) | Processa a lógica das simulações em memória RAM: porta `8000` dedicada à API e equipes, e processos isolados por partida nas portas internas `8001..800N` tuneladas pelo NGINX. |

---

## 3. Navegação da Wiki e Documentação

* 📘 **[Manual de Implantação no Ubuntu (`manual-implantacao-ubuntu.md`)](./manual-implantacao-ubuntu.md):** Guia passo a passo desde a preparação do Ubuntu Server até a subida automatizada dos containers.
* 🧪 **[Como Testar o Software (`como-testar.md`)](./como-testar.md):** Roteiro com comandos básicos de validação de rede, containers, portas e teste multiusuário no navegador.
* ⚙️ **[Automação / Infraestrutura como Código (`../iac/`)](../iac/):** Arquivos `Dockerfile`, `docker-compose.yml`, script de *white-label* e configurações do NGINX.
* 📐 **[Projeto Físico, Lógico e BOM (`../docs/`)](../docs/):** Plantas, topologia de rede do Laboratório CT-12, layout do Rack 32U e orçamento (PNCP).

---

## 4. Requisitos Mínimos de Hardware

| Cenário | Máquina | Observação |
| :--- | :--- | :--- |
| **Teste na nuvem** | Ubuntu Server 24.04 LTS com 2 vCPU e 2 GB de RAM (ex.: AWS `t3.small`) e 20 GB de disco | Com 1 GB de RAM (`t3.micro`), é preciso criar 2 GB de swap. |
| **Laboratório CT-12 (produção)** | Servidor rack 2U, 6 a 8 núcleos, 32 GB de RAM, 2 SSDs de 480 GB em RAID 1 e placa de rede dupla | Cada partida simultânea consome cerca de 100 MB de RAM. |
| **Estações dos usuários** | Qualquer computador com navegador atual, mouse, teclado e fone | Não há instalação nas estações; o acesso é pelo navegador. |

A lista completa de equipamentos de rede e o orçamento estão em [`docs/bom.md`](../docs/bom.md).

## 5. Manual de Primeiros Passos

1. Abra o navegador em qualquer computador ligado à rede do laboratório (ou use o endereço da demonstração na nuvem).
2. Digite o endereço do servidor: `http://solist.ct12.local` (ou `http://10.12.20.10`). Na demonstração na nuvem, use `http://ec2-34-203-223-38.compute-1.amazonaws.com`.
3. Não há login nem cadastro. Escolha um apelido e entre em uma partida.
4. Abra a mesma página em outro computador (ou em outra aba) para entrar na mesma partida e testar o multiusuário.
5. Para validar o servidor pelo terminal, siga o roteiro de [**Como Testar o Software**](./como-testar.md).

## 6. Vídeo Demonstrativo

Assista abaixo à demonstração prática do funcionamento do **Solist**, apresentando a proposta pedagógica, a arquitetura em execução no Ubuntu e o teste em tempo real:

> 🎬 **Link do Vídeo:** [https://www.youtube.com/watch?v=iFnnha_K68s](https://www.youtube.com/watch?v=iFnnha_K68s) *(YouTube, não listado)*  
> *(Duração aproximada: 5 minutos — Apresentação: Beatriz Oliveira Eduão)*