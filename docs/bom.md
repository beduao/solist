# BOM (Bill of Materials) — Laboratório CT-12 (Sala 201)

> **Projeto:** Implantação da Plataforma Local **Solist** para um grupo de pesquisa da área de Educação (teoria marxista e pedagogia socialista)  
> **Base de Cotação:** Planilha exportada do **TP-Link Omada** + **Atas de Registro de Preços Vigentes (PNCP)**  
> **Última Atualização:** 01/12/2026

> **Planilha Orçamentária Completa (Excel/PDF):** [Acessar Planilha BOM - PNCP](./planilhas/bom-ct12-pncp.xlsx) *(anexar após preenchimento dos IDs do PNCP)*

---

## 1. Ativos de Rede e Óptica (Base TP-Link Omada -> Cotação PNCP)

| Tipo Original (Omada) | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Equivalência PNCP) | Marca / Modelo (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| `ER8411` | Roteador / Firewall de Borda (10G) | `[Inserir ID PNCP]` | Roteador VPN Corporativo/Firewall NGFW de rack 19" (1U), mín. 2 portas 10G SFP+ (WAN/LAN), 8 portas Gigabit RJ-45, suporte a VLAN 802.1Q, DPI/IPS, defesa DoS e fonte redundante. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `SG3428X` | Switch Gerenciável L2+/L3 24p Gigabit + 4× SFP+ 10G | `[Inserir ID PNCP]` | Switch gerenciável de rack 19" (1U), 24 portas 10/100/1000 RJ-45 + 4 slots 10G SFP+, roteamento estático L2+/L3, VLAN 802.1Q, ACLs L2-L4, QoS 802.1p, LACP 802.3ad e RSTP. *(1 Distribuição + 2 Acesso)*. | `[Preencher]` | 3 | 0 | `R$ 0,00` | `R$ 0,00` |
| `SG3428XMP` | Switch Gerenciável 24p Gigabit PoE+ + 4× SFP+ 10G | `[Inserir ID PNCP]` | Switch gerenciável de rack 19" (1U), 24 portas Gigabit PoE+ (802.3af/at, budget mín. 384 W) + 4 slots 10G SFP+, comutação 128 Gbps, VLAN, ACL, QoS e Port Security. *(Acesso 03 + PoE WF01)*. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `EAP653` | Access Point Wi-Fi 6 (Teto) | `[Inserir ID PNCP]` | Ponto de Acesso corporativo de teto Wi-Fi 6 (AX3000 Dual-Band), porta Gigabit com alimentação PoE+ (802.3at), suporte a múltiplas SSIDs com tag de VLAN (802.1Q). *(Ponto `WF01`)*. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `OC200` | Controladora de Rede Hardware | `[Inserir ID PNCP]` | Controladora SDN local de gerenciamento centralizado para switches e APs, alimentação PoE (802.3af/at) ou micro-USB, interface Web/HTTPS. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `TL-SM5110-SR` | Transceptor Óptico SFP+ 10G Multimodo | `[Inserir ID PNCP]` | Módulo transceptor óptico SFP+ 10GBASE-SR, fibra multimodo, conector LC Duplex, 850 nm, alcance até 300 m. *(1 WAN + 2 Core/Dist + 6 Dist/Acesso)*. | `[Preencher]` | 9 | 1 | `R$ 0,00` | `R$ 0,00` |
| `MMF (OM3/OM4)` | Cordão Óptico Multimodo LC-LC (2 m) | `[Inserir ID PNCP]` | Cordão óptico duplex multimodo OM3/OM4 (50/125 µm), conectores LC/UPC-LC/UPC, comprimento 2 m (total 10 m para 5 enlaces no rack). | `[Preencher]` | 5 | 1 | `R$ 0,00` | `R$ 0,00` |

---

## 2. Servidor Local (Solist), Rack de Piso 32U e Energia (Cotação PNCP)

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Equivalência PNCP) | Marca / Modelo (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| `Servidor Rack 2U` | Servidor Físico de Aplicação (Solist) | `[Inserir ID PNCP]` | Servidor padrão Rack 19" (2U) com trilhos, Intel Xeon (E-2300/Silver) ou AMD EPYC (mín. 6–8 núcleos), 32 GB RAM DDR4/DDR5 ECC, 2× SSD Enterprise/NVMe 480 GB em RAID 1, NIC Dual-Port Gigabit (ou 10GbE) com LACP, fonte redundante. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `UPS Rack 3 kVA` | No-Break (UPS) Senoidal Online Rack | `[Inserir ID PNCP]` | No-Break topologia Online Dupla Conversão, onda senoidal pura, potência 3000 VA (FP ≥ 0,9), montagem Rack 19" (2U), entrada compatível com 127 V (circuito `B12` 1×20A). | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `Rack Piso 32U` | Rack de Piso Fechado 19" 32U | `[Inserir ID PNCP]` | Rack de piso fechado padrão 19", altura 32U, profundidade útil 800 mm, porta frontal perfurada/acrílico com chave, laterais removíveis, organizadores verticais, pés niveladores e rodízios. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `Kit Ventilação` | Kit Ventilação de Teto para Rack | `[Inserir ID PNCP]` | Kit de exaustão forçada de teto para rack 19" com 4 ventiladores (coolers) bivolt. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `DIO 1U` | Distribuidor Interno Óptico (DIO) | `[Inserir ID PNCP]` | DIO padrão Rack 19" (1U), capacidade 12 a 24 fibras, equipado com bandeja de fusão, extensões (*pigtails*) e acopladores LC Duplex Multimodo OM3/OM4. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `Patch Panel 24p` | Patch Panel 24 Portas Cat6 (Adicional) | `[Inserir ID PNCP]` | Patch Panel 24 portas RJ-45/IDC Cat6, padrão Rack 19" (1U), padrão T568A/B (`PP03` para `WF01`, servidor e reserva). | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |
| `PDU 8T 20A` | Régua de Tomadas (PDU) 19" 1U | `[Inserir ID PNCP]` | Calha/PDU horizontal de 19" (1U) com 8 tomadas padrão NBR 14136 de 20A e proteção contra surtos/disjuntor. | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |

---

## 3. Estações de Trabalho e Periféricos da Área de Trabalho (Clientes Solist -> Cotação PNCP)

| Tipo Original | Tipo Dispositivo | Ata Vigente / ID de Contratação PNCP | Descrição Técnica (Equivalência PNCP) | Marca / Modelo (Ata) | Qtd | Reserva | Preço Unit. (R$) | Preço Total (R$) |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| `Desktop Cliente` | Microcomputador Desktop | `[Inserir ID PNCP]` | Desktop corporativo: Intel Core i5 (12ª gen+) ou AMD Ryzen 5 (5000G+), 16 GB RAM (mín. 8 GB), SSD NVMe 256 GB+, GPU integrada com suporte a WebGL 2.0, interface Gigabit Ethernet RJ-45. *(47 alunos + 1 coordenação)*. | `[Preencher]` | 48 | 2 | `R$ 0,00` | `R$ 0,00` |
| `Monitor 23.8"` | Monitor LED/IPS Full HD | `[Inserir ID PNCP]` | Monitor 23,8" (mín. 21,5"), painel IPS antirreflexo, resolução Full HD (1920×1080), taxa mín. 60 Hz/75 Hz, entrada HDMI/DisplayPort. | `[Preencher]` | 48 | 2 | `R$ 0,00` | `R$ 0,00` |
| `Teclado ABNT2` | Teclado USB com Fio | `[Inserir ID PNCP]` | Teclado padrão ABNT2 com fio USB e suporte a teclas simultâneas (*anti-ghosting* básico na região `WASD`/Espaço). | `[Preencher]` | 48 | 2 | `R$ 0,00` | `R$ 0,00` |
| `Mouse Óptico` | Mouse Óptico USB com Fio | `[Inserir ID PNCP]` | Mouse óptico com fio USB, resolução mín. 1000–1600 DPI, 3 botões com roda de rolagem (*scroll*) funcional. | `[Preencher]` | 48 | 2 | `R$ 0,00` | `R$ 0,00` |
| `Headset Estéreo` | Headset / Fone de Ouvido Estéreo | `[Inserir ID PNCP]` | Fone de ouvido estéreo (2.0) com fio (USB ou P2) e arco acolchoado com isolamento acústico passivo (áudio espacial 2D sem poluição sonora). | `[Preencher]` | 48 | 2 | `R$ 0,00` | `R$ 0,00` |
| `Projetor Teto` | Projetor Multimídia de Teto | `[Inserir ID PNCP]` | Projetor Full HD (mín. 3500 ANSI Lumens), conexão HDMI e suporte de fixação no teto (ponto previsto no item `2.16.6` do TR, exclusive fornecimento). | `[Preencher]` | 1 | 0 | `R$ 0,00` | `R$ 0,00` |

---

## 4. Materiais Passivos Já Inclusos no Edital FEST nº 011/2025 (Sem Custo Adicional)

Os itens abaixo já constam contratados na Seção `2.17` (Cabeamento Estruturado — Sala 201 / CT-12) da planilha orçamentária do Termo de Referência e são integralmente reaproveitados neste projeto:

| Item TR | Descrição do Material Passivo (CT-12) | Qtd | Status no Orçamento de TI |
| :---: | :--- | :---: | :--- |
| `2.17.16` | Cabo par trançado UTP Cat6, capa CM (NBR 14705) | `689,00 m` | Incluso na obra (R$ 0,00) |
| `2.17.14` | Módulo RJ-45 fêmea Cat6 para mobiliário | `48 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.15` | Patch Cord Multilan Extra Flexível Cat6 U/UTP RJ-45 (2,50 m) | `97 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.13` | Conector RJ-45 macho Cat6 | `1 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.18` | Certificação avulsa dos pontos com emissão de relatório | `49 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.12` | Patch Panel 24 Portas RJ-45/IDC Cat6 (`PP01` e `PP02`) | `2 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.8` | Guia de Cabos Fechado Horizontal Padrão 19" (1U) | `8 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.9` | Painel de Fechamento Frontal / Placa Cega (1U) | `8 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.10` | Bandeja Simples Fixa 1U × 290 mm (carga máx. 20 kg) | `2 unid.` | Incluso na obra (R$ 0,00) |
| `2.17.7` | Calha com 6 Tomadas 20A padrão 19" | `1 unid.` | Incluso na obra (R$ 0,00) — **não utilizada no rack**: substituída pela régua PDU de 8 tomadas (seção 2), que atende todos os equipamentos |
| `2.17.19` | Link de entrada — fibra ou cabo Cat6 | `15 unid.` | Incluso na obra (R$ 0,00) |