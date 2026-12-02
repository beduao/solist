# `/docs` — Documentação Técnica do Laboratório CT-12

> **Projeto:** Implantação da Plataforma Local **Solist** — Laboratório de Informática CT-12 (Sala 201)  
> **Responsável Técnica:** Beatriz Oliveira Eduão  
> **Referência Base:** Edital de Seleção Pública nº 011/2025 – FEST (apenas o CT-12 é considerado)  
> **Convenção de versionamento:** toda imagem e diagrama leva a data no nome do arquivo (`nome-AAAA-MM-DD.ext`).

---

## 1. Documentos

| Documento | Conteúdo |
| :--- | :--- |
| [`projeto-fisico.md`](./projeto-fisico.md) | Caracterização da Sala 201, plantas consideradas, decisão pelo Rack de Piso 32U, cabeamento estruturado (Cat6 + fibra OM3/OM4), rotas de eletrodutos e diagrama de ocupação do rack em escala U. |
| [`projeto-logico.md`](./projeto-logico.md) | Arquitetura em três camadas com núcleo colapsado (borda, Core/Distribuição no switch L3 e Acesso), plano de endereçamento IPv4/IPv6 e VLANs (10, 20, 30, 40 e 99), matriz de fluxo e regras de firewall (R01–R10) e arquitetura do serviço de software livre. |
| [`bom.md`](./bom.md) | Bill of Materials: lista de equipamentos (base TP-Link Omada) e orçamento referenciado em Atas de Registro de Preços vigentes no PNCP, além dos materiais passivos já incluídos no Edital. |

---

## 2. Imagens e Diagramas

| Imagem | Descrição | Usada em | Status |
| :--- | :--- | :--- | :---: |
| [`imagens/planta-baixa-ct12.png`](./imagens/planta-baixa-ct12.png) | Recorte da planta baixa do Laboratório CT-12 (Sala 201) extraído do Termo de Referência: 72,63 m² (7,26 × 10,06 m), 48 bancadas e posição do rack. | Projeto Físico | ✅ |
| [`imagens/lancamento-cabos-ct12-2026-12-02.png`](./imagens/lancamento-cabos-ct12-2026-12-02.png) ([`.svg`](./imagens/lancamento-cabos-ct12-2026-12-02.svg)) | Lançamento de cabos: ramos de eletroduto a partir do rack (esquerdo 1201–1212, central 1213–1236, direito 1237–1248 e WF01) com a distribuição nos patch panels e switches. | Projeto Físico | ✅ |
| `imagens/projeto-fisico-omada-2026-12-02.png` | Posicionamento dos equipamentos e mapa de cobertura Wi-Fi gerados no TP-Link Omada Design Hub. | Projeto Físico | ⏳ pendente (exportar do Omada) |
| `imagens/projeto-logico-ct12-2026-12-02.png` | Topologia lógica em três camadas montada no Cisco Packet Tracer (arquivo `.pkt` em `imagens/`). | Projeto Lógico | ⏳ pendente (Packet Tracer) |
| `imagens/diagrama-seguranca-ct12-2026-12-02.png` | Diagrama de segurança: zonas (Gerência, DMZ/Servidores, Usuários, Wi-Fi, WAN), firewall e regras R01–R10, com ícones Cisco e cores por zona. | Projeto Lógico | ⏳ pendente |

### Pré-visualização

**Planta baixa considerada (Edital FEST nº 011/2025 — CT-12)**

![Planta Baixa CT-12](./imagens/planta-baixa-ct12.png)

**Lançamento de cabos — versão 2026-12-02**

![Lançamento de Cabos CT-12](./imagens/lancamento-cabos-ct12-2026-12-02.png)

---

## 3. Planilhas

| Planilha | Descrição | Status |
| :--- | :--- | :---: |
| `planilhas/bom-ct12-pncp.xlsx` | Lista de equipamentos exportada do Omada com as colunas adicionais **Tipo Dispositivo**, **Ata Vigente / link do PNCP** e **Marca**, e o orçamento consolidado. | ⏳ pendente |
