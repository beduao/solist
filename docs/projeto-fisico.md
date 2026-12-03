# Projeto Físico de Redes — Laboratório CT-12 (Sala 201)

> **Projeto:** Implantação da Plataforma Local **Solist** para um grupo de pesquisa da área de Educação (teoria marxista e pedagogia socialista)  
> **Ambiente:** Laboratório de Informática CT-12 (Sala 201) — Centro Tecnológico (UFES / Campus Goiabeiras)  
> **Planta de Referência:** Edital de Seleção Pública nº 011/2025 – FEST (Projeto 1306) — usada apenas como base de layout e dimensões  
> **Última Atualização:** 02/12/2026

---

## 1. Caracterização do Ambiente

A implantação física do serviço **Solist** será realizada exclusivamente no **Laboratório de Informática CT-12 (Sala 201)**, tomando como referência de layout e dimensões a planta do Edital FEST nº 011/2025. **Nenhum material é considerado pré-existente:** todo o cabeamento estruturado, a infraestrutura de encaminhamento, os ativos de rede, o rack, o servidor e as estações de trabalho são especificados e orçados neste projeto (ver [`bom.md`](./bom.md)).

* **Dimensões e Layout:** Sala retangular com área de **72,63 m²** (`7,26 m × 10,06 m`), pé-direito de **2,90 m** com forro modular mineral removível (facilitando o lançamento e manutenção dos eletrodutos superiores) e climatização por 2 condicionadores de ar piso-teto de 36.000 BTUs.
* **Densidade de Usuários e Pontos de Rede:** **48 estações de trabalho cabeadas** (47 pesquisadores/estudantes + 1 estação da coordenação/docente), identificadas de **`1201` a `1248`**, somadas a **1 ponto de Access Point Wi-Fi (`WF01`)** no teto, totalizando **49 pontos certificados** de rede local.
* **Alimentação Elétrica Exclusiva:** Sistema `127/220V`, carga total projetada de `19.076 W`, **96 tomadas 10A** distribuídas no mobiliário (2 por estação) e **circuito elétrico exclusivo `B12` (`1×20A`)** dedicado ao Rack de Telecomunicações.
* **Link de Entrada (Backbone):** Chegada de **Fibra Óptica** por eletroduto de `1"` no canto superior direito (fundo da sala), diretamente sobre a posição do rack.

### Plantas Consideradas
* **Planta Baixa Arquitetônica e Layout (CT-12):** recorte da planta do Edital FEST nº 011/2025 — [`imagens/planta-baixa-ct12-2026-12-02.png`](./imagens/planta-baixa-ct12-2026-12-02.png)

  ![Planta Baixa CT-12](./imagens/planta-baixa-ct12-2026-12-02.png)
* **Planta de Infraestrutura e Lançamento de Cabos:** trajeto dos eletrodutos do rack até os 48 pontos (`1201`–`1248`) e o `WF01`, versão 2026-12-02 — [`imagens/lancamento-cabos-ct12-2026-12-02.png`](./imagens/lancamento-cabos-ct12-2026-12-02.png) (fonte editável: [`.svg`](./imagens/lancamento-cabos-ct12-2026-12-02.svg))

  ![Lançamento de Cabos CT-12](./imagens/lancamento-cabos-ct12-2026-12-02.png)

* **Posicionamento dos Equipamentos e Cobertura Wi-Fi (TP-Link Omada Design Hub):** ![Projeto Físico Omada](./imagens/projeto-fisico-omada-2026-12-02.png)
  Mapa de calor da banda de 5 GHz com o AP `WF01` (EAP653) no centro da sala: sinal forte (≈ −46 dBm, melhor que −65 dBm) em todas as bancadas. Planilha completa do Omada, com as bandas de 2,4/5/6 GHz e a topologia: [`planilhas/omada-solist-ct12-2026-12-02.xlsx`](./planilhas/omada-solist-ct12-2026-12-02.xlsx).

---

## 2. Decisão de Engenharia: Adoção do Rack de Piso 32U (19" × 800 mm)

A planta de referência (Edital) apresenta uma divergência interna entre a planta arquitetônica — que anota um **Rack de 32U** — e a planilha orçamentária/lógica, que especifica um **Rack de Parede 24U × 570 mm** fixado a 2,10 m do piso. Para a implantação real do **Solist**, adota-se o **Rack de Piso Fechado 32U (19" × 800 mm de profundidade)** no canto superior direito da sala, pelos seguintes motivos técnicos:

1. **Profundidade para Servidor Dedicado:** Servidores padrão Rack 19" (2U) exigem profundidade útil entre 650 mm e 750 mm, sendo fisicamente incompatíveis com racks de parede de 570 mm.
2. **Segurança Estrutural para o No-Break (UPS):** Um No-Break senoidal online de 3 kVA (padrão rack 2U) pesa entre 25 kg e 35 kg e deve ser instalado obrigatoriamente na base do rack (`U01–U02`), o que seria inviável em um gabinete suspenso na parede.
3. **Expansão e Segmentação em Três Camadas:** Com 32U, o rack acomoda com folga os 3 Switches de Acesso, o Switch de Distribuição/Core, o Roteador/Firewall, o DIO, os 3 Patch Panels, os 8 guias horizontais e o servidor do Solist, preservando espaço térmico e reserva de crescimento.

---

## 3. Infraestrutura de Cabeamento Estruturado e Lançamento de Cabos

O lançamento segue a norma **ABNT NBR 14565** em arquitetura híbrida (**Fibra Óptica** no backbone/uplink e **Par Trançado Cat6** no cabeamento horizontal):

* **Cabeamento Horizontal (Acesso):** **689 m** de cabo UTP **Cat6** (capa CM retardante a chamas), terminados em **48 módulos RJ-45 fêmea Cat6** integrados às calhas do mobiliário e conectados às estações por **Patch Cords Cat6 extraflexíveis de 2,50 m** (48 unidades, uma por estação; o cabo do `WF01` termina em conector macho direto no AP) e, no rack, por **Patch Cords Cat6 de 1,50 m** para manobra (52 unidades: 49 pontos + 2 enlaces LACP do servidor + 1 da controladora Omada). Cada tipo de patch cord tem 3 unidades de reserva. O cabo é adquirido em **3 caixas de 305 m** (915 m) para atender os 689 m com reserva técnica.
* **Rotas de Eletrodutos (a partir do Rack no canto superior direito):**
  * **Ramo Esquerdo (Parede Esquerda — 12 pontos `1201` a `1212`):** Eletrodutos de PVC rígido de `1"` (`2×1"`) percorrendo o entreforro superior até a calha da parede esquerda, alimentando as 4 mesas simples em sequência.
  * **Ramo Central (Ilha Dupla — 24 pontos `1213` a `1236`):** Eletrodutos de PVC rígido de `1"` (`2×1"`) descendo pela extremidade superior da ilha central dupla, distribuindo os cabos pela calha interna central entre os 12 pares de estações frente a frente (numeração alternada por fileira, conforme o TR: ímpares à esquerda e pares à direita, de `1213`/`1214` junto ao rack até `1235`/`1236`).
  * **Ramo Direito (Parede Direita e Coordenação — 12 pontos `1237` a `1248`):** Eletrodutos de `1"` descendo diretamente junto à parede direita, atendendo as 11 estações de alunos (`1248` junto ao rack, descendo até `1238`) e a estação da coordenação (`1237`, acompanhada de ponto HDMI para o projetor de teto).
  * **Ramo Wireless (Teto — 1 ponto `WF01`):** Eletroduto pelo entreforro saindo do topo do rack até o centro da sala, onde o Access Point é fixado no forro mineral (posição que dá cobertura uniforme às 48 bancadas, conforme o mapa do Omada). O cabo termina em **conector RJ-45 macho** ligado direto ao AP e é alimentado via **PoE+** (dispensando tomada elétrica no teto).
* **Cabeamento Vertical / Uplink (Fibra Óptica):** Fibra Multimodo **OM3/OM4** terminada no **DIO (1U)** com conectores LC Duplex, interligada por cordões ópticos às portas **SFP+ (10 Gbps)** do Roteador/Firewall e do Switch Core/Distribuição.

---

### Plano de Identificação e Certificação de Cabos

**Identificação (etiquetas).** Todo cabo recebe a mesma etiqueta nas duas pontas, impressa e legível, vinculada ao número do ponto de rede (`TR`) da planta de lançamento:

| Elemento | Padrão da etiqueta | Exemplo |
| :--- | :--- | :--- |
| Tomada RJ-45 na bancada | `TR` + número do ponto | `TR1201` |
| Cabo horizontal Cat6 (tomada → patch panel) | mesmo código nas duas extremidades | `TR1201` |
| Porta do patch panel | `PP` + painel + porta, ligada ao ponto | `PP01-P01` ↔ `TR1201` |
| Patch cord (patch panel → switch) | origem → destino | `PP01-P01` → `SW-ACESSO-01 Gi1/0/1` |

Distribuição no rack: `PP01` recebe os pontos `TR1201` a `TR1224`; `PP02` recebe `TR1225` a `TR1248`; `PP03` atende o ponto do ponto de acesso (`WF01`), o servidor e a reserva. As portas dos switches seguem a mesma ordem: `SW-ACESSO-01` atende `TR1201` a `TR1216`, `SW-ACESSO-02` atende `TR1217` a `TR1232` e `SW-ACESSO-03` (PoE+) atende `TR1233` a `TR1248` e o `WF01`.

**Certificação.** Os 49 pontos (48 estações + `WF01`) serão testados, após a instalação, com certificador de campo no modelo *permanent link* para Cat6 (ANSI/TIA-568.2-D). Cada ponto precisa fechar com resultado **PASS** em todos os parâmetros abaixo, e o relatório de cada ponto (PDF ou CSV exportado do certificador) é entregue junto com a obra.

| Parâmetro | O que verifica |
| :--- | :--- |
| Mapa de fios (*wiremap*) | pares corretos, sem inversão, curto ou circuito aberto |
| Comprimento | respeita o limite de 90 m do enlace permanente |
| Atenuação (*insertion loss*) | perda do sinal ao longo do cabo |
| NEXT e PS NEXT | paradiafonia na extremidade próxima (interferência entre pares) |
| ACR-F (FEXT) e PS ACR-F | telediafonia na extremidade distante |
| Perda de retorno (*return loss*) | reflexão causada por conectores e emendas |

Modelo do relatório (preenchido pela contratada na instalação; este projeto ainda não foi executado, então não há medições):

| Ponto | Comprimento (m) | Mapa de fios | Atenuação | NEXT (pior par) | ACR-F | Perda de retorno | Resultado |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `TR1201` | — | — | — | — | — | — | — |

## 4. Layout e Diagrama de Ocupação do Rack de Piso 32U (Escala U)

O layout abaixo é composto por **8 guias de cabo 1U**, **8 placas cegas 1U**, **2 bandejas fixas 1U**, **3 Patch Panels 24p Cat6** (`PP01`, `PP02` e `PP03` para `WF01` e enlaces do servidor), o DIO, os ativos de rede, o servidor físico do Solist, o No-Break senoidal na base e uma **régua PDU 19" de 8 tomadas 20A** (U32), dimensionada para alimentar o roteador, os 4 switches, o servidor com fonte redundante e o kit de ventilação (todos os itens orçados em [`bom.md`](./bom.md)):

```text
+=======================================================================+
|              SISTEMA DE EXAUSTÃO FORÇADA (TETO DO RACK)               |
+=======================================================================+
| [U32] | CALHA DE TOMADAS (PDU) 19" 20A - 8T (CIRCUITO DEDICADO B12)   |
| [U31] | ROTEADOR / FIREWALL DE BORDA (NGFW - WAN FIBRA / SEGURANÇA)   |
| [U30] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U29] | ====== DIO (DISTRIBUIDOR INTERNO ÓPTICO - 12/24F LC) ======== |
| [U28] | SWITCH CORE / DISTRIBUIÇÃO LAYER 3 (SFP+ 10G + RJ-45)         |
| [U27] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U26] | === PATCH PANEL 01 - 24P CAT6 (PONTOS 1201 A 1224 - CT12) === |
| [U25] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U24] | SWITCH DE ACESSO 01 - 24P GIGABIT + SFP+ (PONTOS 1201 A 1216) |
| [U23] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U22] | SWITCH DE ACESSO 02 - 24P GIGABIT + SFP+ (PONTOS 1217 A 1232) |
| [U21] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U20] | === PATCH PANEL 02 - 24P CAT6 (PONTOS 1225 A 1248 - CT12) === |
| [U19] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U18] | SWITCH DE ACESSO 03 - 24P GIGABIT PoE+ (1233 A 1248 + WF01)   |
| [U17] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U16] | === PATCH PANEL 03 - 24P CAT6 (WF01 + SERVIDOR / RESERVA) === |
| [U15] | ----------------- GUIA DE CABO HORIZONTAL 1U ---------------- |
| [U14] | =============== PLACA CEGA 1U (FLUXO TÉRMICO) =============== |
| [U13] | BANDEJA FIXA 1U (CONTROLADORA DE REDE OMADA / AUXILIARES)     |
| [U12] | =============== PLACA CEGA 1U (ESPAÇO RESERVA) ============== |
| [U11] | =============== PLACA CEGA 1U (ESPAÇO RESERVA) ============== |
| [U10] |                                                               |
|       |       SERVIDOR FÍSICO SOLIST (RACK 2U - UBUNTU + DOCKER)      |
| [U09] |     [Dual-Port NIC LACP 2 Gbps | NGINX + Motor + Grafana]     |
| [U08] | ============= PLACA CEGA 1U (ISOLAMENTO TÉRMICO) ============ |
| [U07] | ============== PLACA CEGA 1U (RESERVA EXPANSÃO) ============= |
| [U06] | ============== PLACA CEGA 1U (RESERVA EXPANSÃO) ============= |
| [U05] | ============== PLACA CEGA 1U (RESERVA EXPANSÃO) ============= |
| [U04] | ============== PLACA CEGA 1U (RESERVA EXPANSÃO) ============= |
| [U03] | BANDEJA FIXA 1U (ACESSO LOCAL / MANUTENÇÃO / PERIFÉRICOS)     |
| [U02] |                                                               |
|       |           NO-BREAK (UPS) SENOIDAL RACK MOUNT 3 kVA            |
| [U01] |                       (PESO NA BASE - 2U)                     |
+=======================================================================+
|      BASE DO RACK DE PISO 32U (RODÍZIOS + PÉS NIVELADORES)            |
|  ::: ORGANIZADORES VERTICAIS LATERAIS (ESQUERDA E DIREITA) :::        |
+=======================================================================+
```

> **Justificativa da divisão em 3 Switches de Acesso (24 portas):** O projeto de lógica da planta de referência (Edital) prevê apenas 1 Switch de 48 portas, que ficaria 100% saturado já nas 48 bancadas, sem porta para o AP `WF01` nem para expansão. Distribuindo os **49 pontos** em **3 Switches de 24 portas** (`16 + 16 + 17` portas ocupadas), cada equipamento opera com ~30% de margem livre e garante tolerância parcial a falhas.