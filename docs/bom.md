# BOM (Bill of Materials) — Laboratório CT-12 (Sala 201)

> **Projeto:** Implantação da Plataforma Local **Solist** para um grupo de pesquisa da área de Educação (teoria marxista e pedagogia socialista)  
> **Base de Cotação:** Planilha exportada do **TP-Link Omada** + **Atas de Registro de Preços Vigentes (PNCP)**  
> **Data da consulta ao PNCP:** 02/12/2026 · **Última Atualização:** 02/12/2026

> **Planilha Orçamentária Completa (Excel):** [bom-ct12-pncp.xlsx](./planilhas/bom-ct12-pncp.xlsx)

**Critérios de cotação.** Para cada equipamento foi escolhido, entre as atas de registro de preços publicadas no [PNCP](https://pncp.gov.br/app/atas) com situação *Ativa* e vigência posterior a 02/12/2026, o **menor valor unitário homologado** de um item cuja descrição atende à especificação do projeto, dando preferência às atas que aceitam adesão (*carona*). O **Preço Total** = (Qtd + Reserva) × Preço Unitário. A coluna *Marca/Fornecedor* traz o fornecedor registrado; a marca e o modelo constam no PDF de cada ata. Os itens marcados com ⚠️ têm ressalvas listadas ao fim de cada seção.

---

## 1. Ativos de Rede e Óptica (Base TP-Link Omada → Cotação PNCP)

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Especificação do Projeto) | Marca / Fornecedor (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | ---: | ---: |
| `ER8411` | Roteador / Firewall de Borda (10G) ⚠️ | [`08109126000100-1-000170/2026-000001`](https://pncp.gov.br/app/atas/08109126000100/2026/170/1)<br>Item 2 · Currais Novos/RN<br>Vigência: 28/04/2027 · Adesão: Não informada | Roteador VPN corporativo/firewall de rack 19" (1U), mín. 2 portas 10G SFP+ (WAN/LAN), 8 portas Gigabit RJ-45, VLAN 802.1Q, DPI/IPS, defesa DoS. | INTERLIGA SERVICOS DE COMUNICACAO E AUTOMACAO LTDA<br>*Marca/modelo conforme ata* — item: “Equipamento de roteamento corporativo, rack 1U, processador 16 núcleos ≥ 2,0 GHz, 16 GB RAM” | 1 | 0 | R$ 11.938,81 | R$ 11.938,81 |
| `SG3428X` | Switch Gerenciável L2+/L3 24p Gigabit + 4× SFP+ 10G | [`05461142000170-1-000125/2025-000001`](https://pncp.gov.br/app/atas/05461142000170/2025/125/1)<br>Item 7 · SEPLAG Belo Horizonte/MG<br>Vigência: 25/02/2027 · Adesão: Sim | Switch gerenciável de rack 19" (1U), 24 portas 10/100/1000 RJ-45 + 4 slots 10G SFP+, L2+/L3, VLAN 802.1Q, ACL L2-L4, QoS 802.1p, LACP 802.3ad, RSTP. *(1 Distribuição + 2 Acesso)* | AIDC TECNOLOGIA LTDA<br>*Marca/modelo conforme ata* — item: “Switch de acesso 24 portas, gerenciável, L3, rack 19", mín. 4 portas 10 Gbps” | 3 | 0 | R$ 1.850,00 | R$ 5.550,00 |
| `SG3428XMP` | Switch Gerenciável 24p Gigabit PoE+ + 4× SFP+ 10G ⚠️ | [`21195755000169-1-000050/2026-000001`](https://pncp.gov.br/app/atas/21195755000169/2026/50/1)<br>Item 3 · UFJF (Juiz de Fora/MG)<br>Vigência: 29/09/2027 · Adesão: Não | Switch gerenciável de rack 19" (1U), 24 portas Gigabit PoE+ (802.3af/at, budget mín. 384 W) + 4 slots 10G SFP+, VLAN, ACL, QoS, Port Security. *(Acesso 03 + PoE WF01)* | ALCTEL TELECOMUNICACOES E INFORMATICA LTDA<br>*Marca/modelo conforme ata* — item: “Switch 24 portas 10/100/1000 RJ-45 + 4 mini-GBIC 1/10 Gbps, com portas PoE” | 1 | 0 | R$ 5.600,00 | R$ 5.600,00 |
| `EAP653` | Access Point Wi-Fi 6 (Teto) | [`24791154000107-1-000396/2026-000001`](https://pncp.gov.br/app/atas/24791154000107/2026/396/1)<br>Item 213 · São João do Paraíso/MG<br>Vigência: 25/11/2027 · Adesão: Não | Access point corporativo de teto Wi-Fi 6 (AX3000 dual-band), porta Gigabit PoE+ (802.3at), múltiplos SSIDs com tag 802.1Q. *(Ponto `WF01`)* | TORRA TORRA LTDA<br>*Marca/modelo conforme ata* — item: “Access point corporativo Wi-Fi 6, gerência centralizada, PoE, ≥ 100 usuários, teto/parede, ANATEL” | 1 | 0 | R$ 841,50 | R$ 841,50 |
| `OC200` | Controladora de Rede Hardware ⚠️ | [`12473062000108-1-000042/2025-000001`](https://pncp.gov.br/app/atas/12473062000108/2025/42/1)<br>Item 6101262 · TJ/AL<br>Vigência: 29/09/2027 · Adesão: Não | Controladora SDN local para switches e APs, alimentação PoE ou USB, interface Web/HTTPS. | CLI DIGITAL LTDA<br>*Marca/modelo conforme ata* — item: “Controladora de rede — conforme Termo de Referência e Edital” | 1 | 0 | R$ 2.279,70 | R$ 2.279,70 |
| `TL-SM5110-SR` | Transceptor Óptico SFP+ 10G Multimodo | [`00820295000142-1-000041/2026-000001 (Ata nº 031/2026)`](https://pncp.gov.br/app/editais/00820295000142/2026/41)<br>Item 5 · DPE/MA<br>Vigência: 18/08/2027 · Adesão: Sim | Transceptor SFP+ 10GBASE-SR, multimodo, LC duplex, 850 nm, até 300 m. *(1 WAN + 2 Core/Dist + 6 Dist/Acesso)* | ELETROQUIP COMERCIO E LICITACOES LTDA<br>Marca MILJET (conforme ata) — item: “Transceiver óptico LC, Ethernet 10 Gbps SR SFP+ IEEE 802.3ae” | 9 | 1 | R$ 162,89 | R$ 1.628,90 |
| `MMF (OM3/OM4)` | Cordão Óptico Multimodo LC-LC ⚠️ | [`24772162000106-1-000002/2026-000001`](https://pncp.gov.br/app/atas/24772162000106/2026/2/1)<br>Item 9 · Nova Mutum/MT<br>Vigência: 03/03/2027 · Adesão: Não informada | Cordão óptico duplex multimodo OM3/OM4 (50/125 µm), LC/UPC-LC/UPC, 2 m. *(5 enlaces no rack)* | WELLINGTON PAIVA DAMASCENA LTDA<br>*Marca/modelo conforme ata* — item: “Cordão óptico LC/UPC – LC/UPC 5 m” | 5 | 1 | R$ 50,93 | R$ 305,58 |
| | | | | | | | **Subtotal** | **R$ 28.144,49** |

**Ressalvas:**

- ⚠️ **ER8411:** Supera a especificação mínima.
- ⚠️ **SG3428XMP:** Orçamento PoE (W) não informado na ata: confirmar ≥ 384 W.
- ⚠️ **OC200:** Descrição genérica na ata: confirmar compatibilidade com Omada.
- ⚠️ **MMF (OM3/OM4):** Ata não informa o modo (MM/SM) e o comprimento é 5 m (especificado 2 m): exigir OM3/OM4 na adesão.

---

## 2. Servidor Local (Solist), Rack de Piso e Energia (Cotação PNCP)

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Especificação do Projeto) | Marca / Fornecedor (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | ---: | ---: |
| `Servidor Rack 2U` | Servidor Físico de Aplicação (Solist) ⚠️ | [`00509018000113-1-000110/2025-000001`](https://pncp.gov.br/app/atas/00509018000113/2025/110/1)<br>Item 1 · TSE<br>Vigência: 20/03/2027 · Adesão: Não | Servidor rack 19" (2U), Xeon E-2300/Silver ou EPYC (6–8 núcleos), 32 GB ECC, 2× SSD 480 GB RAID 1, NIC dual-port com LACP, fonte redundante. | TORINO INFORMATICA LTDA<br>*Marca/modelo conforme ata* — item: “Servidor” | 1 | 0 | R$ 36.500,00 | R$ 36.500,00 |
| `UPS Rack 3 kVA` | No-Break (UPS) Senoidal Rack 3 kVA ⚠️ | [`10700073000140-1-000024/2026-000004`](https://pncp.gov.br/app/atas/10700073000140/2026/24/4)<br>Item 12 · FMS Iconha/ES<br>Vigência: 30/11/2027 · Adesão: Sim | No-break senoidal 3000 VA (FP ≥ 0,9), rack 19" (2U), preferencialmente online dupla conversão, entrada 127 V (circuito `B12` 1×20 A). | J3L SOLUCOES EM TECNOLOGIA E SERVICOS LTDA<br>*Marca/modelo conforme ata* — item: “Nobreak senoidal tipo rack 3000 VA” | 1 | 0 | R$ 6.980,00 | R$ 6.980,00 |
| `Rack Piso 32U` | Rack de Piso Fechado 19" ⚠️ | [`10700073000140-1-000024/2026-000007`](https://pncp.gov.br/app/atas/10700073000140/2026/24/7)<br>Item 17 · FMS Iconha/ES<br>Vigência: 30/11/2027 · Adesão: Sim | Rack de piso fechado 19", mín. 32U, profundidade útil ≥ 800 mm, porta frontal com chave, laterais removíveis, pés niveladores e rodízios. | VITOR ALFREDO THOMAS LTDA<br>*Marca/modelo conforme ata* — item: “Rack padrão 19" 36U × 1070 mm, piso” | 1 | 0 | R$ 4.000,00 | R$ 4.000,00 |
| `Kit Ventilação` | Kit Ventilação de Teto para Rack ⚠️ | [`46429379000150-1-000099/2026`](https://pncp.gov.br/app/editais/46429379000150/2026/99)<br>Item 115 · São João da Boa Vista/SP<br>Vigência: 10/08/2027 · Adesão: Não | Kit de exaustão forçada de teto para rack 19", bivolt. | PROSUN INFORMATICA LTDA<br>*Marca/modelo conforme ata* — item: “Sistema duplo de ventilação para rack — 2 ventiladores 120×120×38 mm, bivolt, LED de status” | 1 | 0 | R$ 315,00 | R$ 315,00 |
| `DIO 1U` | Distribuidor Interno Óptico (DIO) | [`76282656000106-1-000930/2026-000001`](https://pncp.gov.br/app/atas/76282656000106/2026/930/1)<br>Item 13 · Maringá/PR<br>Vigência: 16/11/2027 · Adesão: Não | DIO rack 19" (1U), 12–24 fibras, bandeja de fusão, pigtails e acopladores LC duplex MM OM3/OM4. | MISSAO CRITICA TECNOLOGIA EM REDES LTDA<br>*Marca/modelo conforme ata* — item: “Distribuidor Óptico Interno — DIO” | 1 | 0 | R$ 310,00 | R$ 310,00 |
| `PDU 8T 20A` | Régua de Tomadas (PDU) 19" 1U | [`24791154000107-1-000396/2026-000001`](https://pncp.gov.br/app/atas/24791154000107/2026/396/1)<br>Item 221 · São João do Paraíso/MG<br>Vigência: 25/11/2027 · Adesão: Não | Régua/PDU horizontal 19" (1U), 8 tomadas NBR 14136 20 A. | TORRA TORRA LTDA<br>*Marca/modelo conforme ata* — item: “Régua de tomadas para rack 19" com 8 tomadas NBR 14136, 1U” | 1 | 0 | R$ 91,50 | R$ 91,50 |
| | | | | | | | **Subtotal** | **R$ 48.196,50** |

**Ressalvas:**

- ⚠️ **Servidor Rack 2U:** Conferir configuração no termo de referência da ata.
- ⚠️ **UPS Rack 3 kVA:** Ata não garante topologia online dupla conversão.
- ⚠️ **Rack Piso 32U:** 36U × 1070 mm, superior ao 32U × 800 mm especificado.
- ⚠️ **Kit Ventilação:** 2 ventiladores (especificado 4).

---

## 3. Estações de Trabalho e Periféricos da Área de Trabalho (Clientes Solist → Cotação PNCP)

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Especificação do Projeto) | Marca / Fornecedor (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | ---: | ---: |
| `Desktop Cliente` | Microcomputador Desktop | [`24791154000107-1-000396/2026-000001`](https://pncp.gov.br/app/atas/24791154000107/2026/396/1)<br>Item 278 · São João do Paraíso/MG<br>Vigência: 25/11/2027 · Adesão: Não | Desktop: Core i5 12ª ger.+ ou Ryzen 5 5000G+, 16 GB RAM (mín. 8 GB), SSD NVMe 256 GB+, GPU integrada com WebGL 2.0, Gigabit Ethernet. *(47 alunos + 1 coordenação)* | TORRA TORRA LTDA<br>*Marca/modelo conforme ata* — item: “Microcomputador desktop, ≥ 6 núcleos/12 threads (ref. Intel Core i5 12ª ger. ou AMD Ryzen 5 5600G)” | 48 | 2 | R$ 2.898,98 | R$ 144.949,00 |
| `Monitor 23.8"` | Monitor LED/IPS Full HD | [`13393178000191-1-000060/2026-000001`](https://pncp.gov.br/app/atas/13393178000191/2026/60/1)<br>Item 8076179 · Heliópolis/BA<br>Vigência: 03/11/2027 · Adesão: Sim | Monitor 23,8" (mín. 21,5") IPS antirreflexo, Full HD, ≥ 60 Hz, HDMI/DisplayPort. | HÉLIOS B2G LTDA<br>*Marca/modelo conforme ata* — item: “Monitor 23,8" IPS Full HD 1920×1080, HDMI e VGA, VESA 100, garantia 36 meses” | 48 | 2 | R$ 460,50 | R$ 23.025,00 |
| `Teclado ABNT2` | Teclado USB com Fio | [`09084815000170-1-000077/2026-000001`](https://pncp.gov.br/app/atas/09084815000170/2026/77/1)<br>Item 81 · Município de Patos/PB<br>Vigência: 15/09/2027 · Adesão: Sim | Teclado ABNT2 USB com fio. | JOSIVAN MELQUIADES NOBREGA<br>*Marca/modelo conforme ata* — item: “Teclado USB ABNT2, com fio, padrão brasileiro” | 48 | 2 | R$ 25,00 | R$ 1.250,00 |
| `Mouse Óptico` | Mouse Óptico USB com Fio | [`46523171000104-1-000122/2026-000001`](https://pncp.gov.br/app/atas/46523171000104/2026/122/1)<br>Item 1 · Osasco/SP<br>Vigência: 22/10/2027 · Adesão: Sim | Mouse óptico USB com fio, 1000–1600 DPI, 3 botões com scroll. | NASH TECH DISTRIBUIDORA LTDA<br>*Marca/modelo conforme ata* — item: “Mouse óptico USB com fio, ≥ 1200 dpi, ≥ 2 botões, scroll” | 48 | 2 | R$ 12,00 | R$ 600,00 |
| `Headset Estéreo` | Headset / Fone de Ouvido Estéreo | [`46523171000104-1-000122/2026-000001`](https://pncp.gov.br/app/atas/46523171000104/2026/122/1)<br>Item 2 · Osasco/SP<br>Vigência: 22/10/2027 · Adesão: Sim | Headset estéreo com fio (USB ou P2), arco acolchoado. | NASH TECH DISTRIBUIDORA LTDA<br>*Marca/modelo conforme ata* — item: “Headset com microfone, controle de volume, plugue P2 3,5 mm, cabo ≥ 1,8 m” | 48 | 2 | R$ 75,00 | R$ 3.750,00 |
| `Projetor Teto` | Projetor Multimídia de Teto | [`12075748000132-1-000046/2026-000006`](https://pncp.gov.br/app/atas/12075748000132/2026/46/6)<br>Item 12 · CINCATARINA (Florianópolis/SC)<br>Vigência: 12/06/2027 · Adesão: Sim | Projetor Full HD (mín. 3500 lm), entrada HDMI, instalação no teto. | K2M MAQUINAS LTDA<br>*Marca/modelo conforme ata* — item: “Projetor multimídia LCD Full HD, ≥ 7000 lm, 2 HDMI, wireless” | 1 | 0 | R$ 1.654,00 | R$ 1.654,00 |
| `Suporte Projetor Teto` | Suporte de Teto para Projetor | [`88594999000195-1-000733/2026-000001`](https://pncp.gov.br/app/atas/88594999000195/2026/733/1)<br>Item 1 · Garibaldi/RS<br>Vigência: 21/06/2027 · Adesão: Não | Suporte universal de teto para projetor, haste ajustável, carga ≥ 10 kg, com kit de fixação. | G L O SERVICOS E EQUIPAMENTOS LTDA<br>*Marca/modelo conforme ata* — item: “Suporte para projetor em aço/alumínio, carga ≥ 10 kg, haste ajustável 300–1200 mm, giro 360°, fixação em laje/viga, passagem interna de cabos” | 1 | 0 | R$ 92,00 | R$ 92,00 |
| `Cabo HDMI 15 m` | Cabo HDMI 15 m (Projetor → Mesa 1237) | [`19459687000156-1-000034/2025-000001`](https://pncp.gov.br/app/atas/19459687000156/2025/34/1)<br>Item 8 · FME Pedro Afonso/TO<br>Vigência: 09/01/2027 · Adesão: Não informada | Cabo HDMI 15 m (Full HD), do projetor pelo entreforro até a mesa da coordenação (`1237`). | PA DISTRIBUIDORA E SERVICOS LTDA<br>*Marca/modelo conforme ata* — item: “Cabo HDMI 1.4, 15 metros” | 1 | 0 | R$ 50,46 | R$ 50,46 |
| | | | | | | | **Subtotal** | **R$ 175.370,46** |

---

## 4. Cabeamento Estruturado, Infraestrutura de Encaminhamento e Acessórios do Rack (Cotação PNCP)

Nenhum material é considerado pré-existente: a planta do Edital FEST nº 011/2025 serve apenas como **referência de layout e dimensões** da sala. Todo o cabeamento estruturado, a infraestrutura de encaminhamento e os acessórios do rack são orçados neste projeto, com quantidades calculadas a partir da [planta de lançamento de cabos](./imagens/lancamento-cabos-ct12-2026-12-02.png):

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Especificação do Projeto) | Marca / Fornecedor (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | ---: | ---: |
| `Cabo UTP Cat6 (cx. 305 m)` | Cabo U/UTP Cat6 — caixa 305 m | [`24791154000107-1-000396/2026-000001`](https://pncp.gov.br/app/atas/24791154000107/2026/396/1)<br>Item 205 · São João do Paraíso/MG<br>Vigência: 25/11/2027 · Adesão: Não | Cabo U/UTP Cat6 4 pares 23 AWG, capa CM, caixa 305 m. *(689 m horizontais para 49 pontos → 3 caixas = 915 m)* | TORRA TORRA LTDA<br>*Marca/modelo conforme ata* — item: “Cabo de rede UTP Cat6, 4 pares, 23 AWG, cobre, ANATEL, caixa 305 m” | 3 | 0 | R$ 786,50 | R$ 2.359,50 |
| `Keystone RJ-45 Cat6` | Módulo RJ-45 Fêmea Cat6 (Keystone) | [`11336672000199-1-000001/2026-000001`](https://pncp.gov.br/app/atas/11336672000199/2026/1/1)<br>Item 49 · FMS Gurupi/TO<br>Vigência: 27/11/2027 · Adesão: Sim | RJ-45 fêmea Cat6 keystone, IDC T568A/B *(pontos `1201`–`1248`)*. | GS COMERCIO DE EQUIPAMENTOS E SERVICOS LTDA<br>*Marca/modelo conforme ata* — item: “Conector fêmea keystone RJ-45 Cat6” | 48 | 2 | R$ 8,36 | R$ 418,00 |
| `RJ-45 Macho Cat6` | Conector RJ-45 Macho Cat6 ⚠️ | [`11336672000199-1-000001/2026-000001`](https://pncp.gov.br/app/atas/11336672000199/2026/1/1)<br>Item 51 · FMS Gurupi/TO<br>Vigência: 27/11/2027 · Adesão: Sim | RJ-45 macho Cat6 para terminar o cabo do ponto `WF01` direto no AP (dispensa patch cord no teto). | ELIZABETE DE O BRITO PIRES LTDA<br>*Marca/modelo conforme ata* — item: “Conector RJ-45 Cat6” | 1 | 4 | R$ 2,10 | R$ 10,50 |
| `Patch Panel 24p` | Patch Panel 24 Portas Cat6 1U | [`04632212000142-1-000135/2026-000003`](https://pncp.gov.br/app/atas/04632212000142/2026/135/3)<br>Item 7877937 · Presidente Médici/RO<br>Vigência: 07/10/2027 · Adesão: Não | Patch panel 19" 1U, 24 portas Cat6 *(`PP01`: 1201–1224 · `PP02`: 1225–1248 · `PP03`: WF01, servidor e reserva)*. | 55.495.258 ARLINDO GONCALVES DA LUZ JUNIOR<br>*Marca/modelo conforme ata* — item: “Patch panel 24 portas Cat6 (Classe E), 1U, rack 19"” | 3 | 0 | R$ 229,00 | R$ 687,00 |
| `Patch Cord Cat6 2,5 m` | Patch Cord Cat6 U/UTP 2,50 m | [`45176005000108-1-000349/2026-000007`](https://pncp.gov.br/app/atas/45176005000108/2026/349/7)<br>Item 78 · Taubaté/SP<br>Vigência: 10/11/2027 · Adesão: Não | Patch cord Cat6 2,50 m *(48 estações; o AP recebe o cabo horizontal com conector macho)*. | OGD COMERCIO E SERVIÇOS DE PEÇAS LTDA<br>*Marca/modelo conforme ata* — item: “Patch cord 2,5 m Cat6” | 48 | 3 | R$ 13,30 | R$ 678,30 |
| `Patch Cord Cat6 1,5 m` | Patch Cord Cat6 U/UTP 1,50 m (Manobra) | [`45176005000108-1-000349/2026-000006`](https://pncp.gov.br/app/atas/45176005000108/2026/349/6)<br>Item 30 · Taubaté/SP<br>Vigência: 08/11/2027 · Adesão: Não | Patch cord Cat6 1,50 m para manobra *(49 pontos → switch + 2 enlaces LACP do servidor + 1 controladora Omada)*. | M3. BUSINESS GROUP LTDA<br>*Marca/modelo conforme ata* — item: “Patch cord 1,5 m Cat6” | 52 | 3 | R$ 11,88 | R$ 653,40 |
| `Guia de Cabos 1U` | Organizador Horizontal 19" 1U | [`76282656000106-1-000930/2026-000001`](https://pncp.gov.br/app/atas/76282656000106/2026/930/1)<br>Item 4 · Maringá/PR<br>Vigência: 16/11/2027 · Adesão: Não | Guia de cabos horizontal 19" 1U. | MISSAO CRITICA TECNOLOGIA EM REDES LTDA<br>*Marca/modelo conforme ata* — item: “Guia de cabos 1U, padrão 19"” | 8 | 0 | R$ 24,80 | R$ 198,40 |
| `Placa Cega 1U` | Painel de Fechamento Frontal 19" 1U | [`10700073000140-1-000024/2026-000002`](https://pncp.gov.br/app/atas/10700073000140/2026/24/2)<br>Item 4 · FMS Iconha/ES<br>Vigência: 30/11/2027 · Adesão: Sim | Placa cega 19" 1U para fechamento e fluxo de ar. | G.I.S. COMERCIAL SANTANA LTDA<br>*Marca/modelo conforme ata* — item: “Frente falsa para rack de 19"” | 8 | 0 | R$ 60,00 | R$ 480,00 |
| `Bandeja Fixa 1U` | Bandeja Fixa 19" 1U | [`24417065000103-1-000037/2026-000001`](https://pncp.gov.br/app/atas/24417065000103/2026/37/1)<br>Item 13 · PGJ Recife/PE<br>Vigência: 30/06/2027 · Adesão: Sim | Bandeja fixa 19" 1U *(controladora Omada e manutenção)*. | MULTIREDE DISTRIBUIDORA LTDA<br>*Marca/modelo conforme ata* — item: “Bandeja para rack 19", 1U, profundidade 400 mm, aço 1,2 mm” | 2 | 0 | R$ 52,00 | R$ 104,00 |
| `Eletroduto PVC 1"` | Eletroduto PVC Rígido 1" (barra 3 m) | [`95778056000188-1-000078/2026-000001`](https://pncp.gov.br/app/atas/95778056000188/2026/78/1)<br>Item 8127432 · Cocal do Sul/SC<br>Vigência: 17/11/2027 · Adesão: Sim | Eletroduto PVC rígido 1", barra 3 m *(≈ 64 m medidos na planta + 10%)*. | AMPERIAL MATERIAIS ELETRICOS LTDA<br>*Marca/modelo conforme ata* — item: “Tubo eletroduto PVC 1", barra 3 m” | 24 | 0 | R$ 10,37 | R$ 248,88 |
| `Luva PVC 1"` | Luva para Eletroduto PVC 1" | [`95778056000188-1-000078/2026-000001`](https://pncp.gov.br/app/atas/95778056000188/2026/78/1)<br>Item 8127425 · Cocal do Sul/SC<br>Vigência: 17/11/2027 · Adesão: Sim | Luva para emenda de eletroduto 1" *(1 por barra)*. | AMPERIAL MATERIAIS ELETRICOS LTDA<br>*Marca/modelo conforme ata* — item: “Luva para eletroduto 1"” | 24 | 0 | R$ 1,06 | R$ 25,44 |
| `Curva 90° PVC 1"` | Curva 90° para Eletroduto PVC 1" | [`95778056000188-1-000078/2026-000001`](https://pncp.gov.br/app/atas/95778056000188/2026/78/1)<br>Item 8127412 · Cocal do Sul/SC<br>Vigência: 17/11/2027 · Adesão: Sim | Curva 90° 1" para mudanças de direção e descidas às bancadas. | AMPERIAL MATERIAIS ELETRICOS LTDA<br>*Marca/modelo conforme ata* — item: “Curva para eletroduto PVC antichama 1" × 90°” | 16 | 0 | R$ 2,22 | R$ 35,52 |
| `Abraçadeira 1"` | Abraçadeira para Eletroduto 1" | [`95778056000188-1-000078/2026-000001`](https://pncp.gov.br/app/atas/95778056000188/2026/78/1)<br>Item 8127450 · Cocal do Sul/SC<br>Vigência: 17/11/2027 · Adesão: Sim | Abraçadeira para fixação do eletroduto 1" *(≈ 1 a cada metro)*. | AMPERIAL MATERIAIS ELETRICOS LTDA<br>*Marca/modelo conforme ata* — item: “Abraçadeira para eletroduto 1"” | 64 | 0 | R$ 0,30 | R$ 19,20 |
| `Certificação Cat6` | Serviço de Certificação de Ponto Cat6 | [`76205814000124-1-000277/2026-000001`](https://pncp.gov.br/app/atas/76205814000124/2026/277/1)<br>Item 7 · Marechal Cândido Rondon/PR<br>Vigência: 25/11/2027 · Adesão: Não | Certificação de campo de cada ponto (Permanent Link Cat6/Classe E, ANSI/TIA-568-C.2) com relatório. | VOUGUE FABRICACAO DE ESTRUTURAS E COMERCIO DE EQUIPAMENTOS ELETRICOS LTDA<br>*Marca/modelo conforme ata* — item: “Prestação de serviço — certificação de cabeamento de dados” | 49 | 0 | R$ 69,00 | R$ 3.381,00 |
| | | | | | | | **Subtotal** | **R$ 9.299,14** |

**Ressalvas:**

- ⚠️ **RJ-45 Macho Cat6:** Fornecedor do item difere do da mesma ata: confirmar no PDF.

---

## 5. Resumo do Orçamento

| Seção | Escopo | Valor (R$) |
| :---: | :--- | ---: |
| 1 | Ativos de rede e óptica (roteador, 4 switches, AP, controladora, transceptores e cordões) | R$ 28.144,49 |
| 2 | Servidor do Solist, rack de piso, ventilação, DIO, régua PDU e no-break | R$ 48.196,50 |
| 3 | Estações de trabalho (48 conjuntos + 2 reservas), projetor de teto com suporte e cabo HDMI | R$ 175.370,46 |
| 4 | Cabeamento estruturado, eletrodutos e conexões, acessórios do rack e certificação | R$ 9.299,14 |
| — | Licenças de software (Ubuntu, Docker, NGINX, Bun, Solist — software livre) | R$ 0,00 |
| | **Total geral** | **R$ 261.010,59** |

**Como ler o total.** O orçamento cobre o laboratório completo, e dá para separar em duas partes:

| Parte | Seções | Valor (R$) |
| :--- | :---: | ---: |
| Infraestrutura de rede e servidor (ativos, servidor, rack, energia e cabeamento) | 1, 2 e 4 | R$ 85.640,13 |
| Estações de trabalho e sala (48 conjuntos + 2 reservas, projetor, suporte e cabo HDMI) | 3 | R$ 175.370,46 |
| **Total geral** | | **R$ 261.010,59** |

Quem já dispõe dos computadores e do projetor investe apenas na primeira parte.

> **Fora do orçamento de TI:** obras de adequação predial (piso, forro, pintura, climatização, quadro elétrico e mobiliário). O **circuito elétrico dedicado ao rack** é **pré-requisito** da instalação e deve ser providenciado pela instituição.

> **Observação:** atas sem adesão permitida (*Adesão: Não*) servem como **referência de preço** — a aquisição exige adesão autorizada pelo órgão gerenciador ou licitação própria.
