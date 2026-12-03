# `/docs` — Documentação Técnica do Laboratório CT-12

> **Projeto:** Implantação da Plataforma Local **Solist** — Laboratório de Informática CT-12 (Sala 201)  
> **Responsável Técnica:** Beatriz Oliveira Eduão  
> **Planta de Referência:** Edital de Seleção Pública nº 011/2025 – FEST (apenas o CT-12; usada só como base de layout e dimensões — todos os materiais são orçados do zero)  
> **Convenção de versionamento:** toda imagem e diagrama leva a data no nome do arquivo (`nome-AAAA-MM-DD.ext`).

---

## 1. Documentos

| Documento | Conteúdo |
| :--- | :--- |
| [`projeto-fisico.md`](./projeto-fisico.md) | Caracterização da Sala 201, plantas consideradas, decisão pelo Rack de Piso 32U, cabeamento estruturado (Cat6 + fibra OM3/OM4), rotas de eletrodutos e diagrama de ocupação do rack em escala U. |
| [`projeto-logico.md`](./projeto-logico.md) | Arquitetura em três camadas com núcleo colapsado (borda, Core/Distribuição no switch L3 e Acesso), plano de endereçamento IPv4/IPv6 e VLANs (10, 20, 30, 40 e 99), matriz de fluxo e regras de firewall (R01–R10) e arquitetura do serviço de software livre. |
| [`bom.md`](./bom.md) | Bill of Materials: lista de equipamentos (base TP-Link Omada) e orçamento referenciado em Atas de Registro de Preços vigentes no PNCP, cobrindo ativos de rede, servidor, rack, energia, estações, cabeamento estruturado, eletrodutos e certificação (nenhum item é considerado pré-existente). |

---

## 2. Imagens e Diagramas

| Imagem | Descrição | Usada em | Status |
| :--- | :--- | :--- | :---: |
| [`imagens/planta-baixa-ct12-2026-12-02.png`](./imagens/planta-baixa-ct12-2026-12-02.png) | Recorte da planta baixa do Laboratório CT-12 (Sala 201) extraído do Termo de Referência: 72,63 m² (7,26 × 10,06 m), 48 bancadas e posição do rack. | Projeto Físico | ✅ |
| [`imagens/lancamento-cabos-ct12-2026-12-02.png`](./imagens/lancamento-cabos-ct12-2026-12-02.png) ([`.svg`](./imagens/lancamento-cabos-ct12-2026-12-02.svg)) | Lançamento de cabos: ramos de eletroduto a partir do rack (esquerdo 1201–1212, central 1213–1236, direito 1237–1248 e WF01) com a distribuição nos patch panels e switches. | Projeto Físico | ✅ |
| [`imagens/projeto-fisico-omada-2026-12-02.png`](./imagens/projeto-fisico-omada-2026-12-02.png) | Posicionamento dos equipamentos e mapa de calor Wi-Fi (5 GHz) gerados no TP-Link Omada Design Hub: AP `WF01` no centro da sala e ativos no rack. | Projeto Físico | ✅ |
| [`imagens/projeto-logico-ct12-2026-12-02.png`](./imagens/projeto-logico-ct12-2026-12-02.png) ([`.pkt`](./imagens/projeto-logico-ct12-2026-12-02.pkt)) | Topologia lógica em três camadas montada no Cisco Packet Tracer 8.2.2, com zonas por VLAN; configurações dos equipamentos e testes em [`packet-tracer/`](./packet-tracer/README.md). | Projeto Lógico | ✅ |
| [`imagens/diagrama-seguranca-ct12-2026-12-02.png`](./imagens/diagrama-seguranca-ct12-2026-12-02.png) ([`.drawio`](./imagens/diagrama-seguranca-ct12-2026-12-02.drawio)) | Diagrama de segurança: zonas (WAN, Borda, Core, Gerência, Servidores/DMZ, Usuários, Wi-Fi, Blackhole), pontos de filtragem (ACL de borda e ACLs nas SVIs) e fluxos permitidos/bloqueados R01–R10, com ícones Cisco e cores por zona. | Projeto Lógico | ✅ |

### Pré-visualização

**Planta baixa considerada (Edital FEST nº 011/2025 — CT-12)**

![Planta Baixa CT-12](./imagens/planta-baixa-ct12-2026-12-02.png)

**Lançamento de cabos — versão 2026-12-02**

![Lançamento de Cabos CT-12](./imagens/lancamento-cabos-ct12-2026-12-02.png)

---

## 3. Planilhas

| Planilha | Descrição | Status |
| :--- | :--- | :---: |
| [`planilhas/bom-ct12-pncp.xlsx`](./planilhas/bom-ct12-pncp.xlsx) | **BOM oficial**: exportação do TP-Link Omada (7 abas, com planta, topologia e mapas de cobertura) editada conforme o slide — colunas em laranja **Tipo Original (manter)**, **Tipo Dispositivo**, **Ata Vigente / ID de Contratação PNCP** (com link) e **Marca**, preços em R$, descrições em português, itens complementares (servidor, rack, estações, cabeamento) e abas *Resumo* e *Metodologia*. Total: **R$ 261.010,59** (consulta de 02/12/2026). | ✅ concluída |
| [`planilhas/omada-solist-ct12-2026-12-02.xlsx`](./planilhas/omada-solist-ct12-2026-12-02.xlsx) | Exportação bruta do Omada Design Hub, mantida sem edição como fonte. | ✅ concluída |
