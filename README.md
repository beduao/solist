# Solist — Projeto de Infraestrutura de Rede e Implantação Local (Laboratório CT-12)

> **Responsável Técnica:** Beatriz Oliveira Eduão  
> **Público-Alvo / Cliente:** Grupo de pesquisa da área de Educação (teoria marxista e pedagogia socialista)  
> **Ambiente de Implantação:** Laboratório de Informática Multiusuários — Sala 201 (Prédio CT-12)  
> **Status do Projeto:** Especificação Executiva, Projeto Físico/Lógico e Orçamento (PNCP)

---

## 1. Descrição Executiva do Projeto

Este repositório documenta o projeto completo de infraestrutura de rede local e a implantação da solução **Solist** no Laboratório CT-12 (Sala 201), com capacidade para **48 estações de trabalho simultâneas** (47 pesquisadores/estudantes e 1 estação de coordenação) e cobertura sem fio dedicada.

O **Solist** é uma plataforma interativa multiusuário instalada localmente para apoiar oficinas pedagógicas, experimentos sociais e debates críticos conduzidos pelo grupo de pesquisa nas linhas de *Arte, Cultura, Educação e Marxismo*, *Novas Pedagogias e Relações Político-Sociais*, *Psicologia Histórico-Cultural* e *Educação Física*. A proposta transforma o laboratório em um espaço autônomo de vivência e análise sobre a cultura digital contemporânea — livre de plataformas comerciais fechadas, mensalidades em nuvem ou coleta de dados por grandes corporações.

---

## 2. Contexto e Problema de Negócio

O grupo de pesquisa investiga como artefatos culturais, mídias e tecnologias reproduzem relações sociais e de produção. Contudo, ao levar dinâmicas digitais interativas para a prática formativa em laboratório, pesquisadores e docentes enfrentam três entraves recorrentes:

1. **Dependência de Plataformas Comerciais:** Aplicações digitais tradicionais operam em servidores fechados de grandes empresas, submetendo os participantes a anúncios, rastreamento de dados, barreiras de pagamento e regras opacas que contradizem a autonomia pedagógica do grupo.
2. **Instabilidade em Atividades Coletivas:** Quando dezenas de participantes acessam simultaneamente sistemas hospedados na internet externa, oscilações no link externo geram atrasos e desconexões que interrompem as oficinas.
3. **Ausência de Infraestrutura de Rede e de Equipamentos:** A Sala 201 (CT-12), cuja planta do Edital de Seleção Pública nº 011/2025 (FEST) é usada como referência de layout, não dispõe de cabeamento estruturado, equipamentos ativos de rede, servidor local, proteção elétrica dedicada, computadores para as 48 bancadas nem de uma plataforma digital pronta para uso — tudo precisa ser especificado e adquirido.

A implantação local do **Solist** resolve esses três pontos ao explorar um **paradoxo pedagógico central**: na experiência em tela, os participantes vivenciam uma simulação de escassez de recursos, competição extrema e individualismo — servindo como material empírico imediato para crítica social em sala; nos bastidores, toda a infraestrutura opera de forma coletiva, transparente, auditável e hospedada dentro do próprio laboratório.

---

## 3. Objetivos do Projeto

* **Projetar a infraestrutura física e lógica** da rede do Laboratório CT-12 para operar 48 estações cabeadas e dispositivos móveis sem gargalos durante oficinas simultâneas.
* **Garantir autonomia operacional e privacidade total**, hospedando o **Solist** em um servidor local dedicado, capaz de funcionar integralmente mesmo sem conexão externa à internet.
* **Assegurar proteção elétrica e continuidade**, implantando um Rack de Piso 32U com alimentação ininterrupta ligada ao circuito elétrico exclusivo do laboratório.
* **Fornecer automação reprodutível e demonstração prévia**, disponibilizando scripts de implantação padronizada para Linux Ubuntu e um ambiente de teste temporário em nuvem para validação antes da compra dos equipamentos.
* **Apresentar orçamento transparente**, fundamentado em Atas de Registro de Preços vigentes no Portal Nacional de Contratações Públicas (PNCP).

---

## 4. Escopo Resumido

### O que está incluso
* Projeto físico de rede, layout de ocupação do **Rack de Piso 32U** e projeto do cabeamento estruturado (Cat6 + fibra óptica) e dos eletrodutos da **Sala 201 (Prédio CT-12)**.
* Projeto lógico de segmentação da rede, endereçamento, política de segurança e controle de acesso entre áreas.
* Lista de materiais (BOM) e orçamento referenciado no PNCP, feito do zero, para ativos de rede, servidor físico do **Solist**, proteção elétrica, rack de piso e acessórios, cabeamento estruturado, eletrodutos, certificação dos 49 pontos, 48 estações de trabalho com periféricos adequados à plataforma e projetor de teto.
* Arquivos de automação para subida padronizada do **Solist** em servidor Ubuntu e ambiente de demonstração (*Test Drive*) na nuvem.
* Manual Executivo para a coordenação/setor de compras, Wiki técnica e vídeo demonstrativo.

### O que não está incluso
* Obras de adequação predial: piso, forro, pintura, climatização, quadro elétrico e mobiliário. O circuito elétrico dedicado ao rack é **pré-requisito** da instalação, a cargo da instituição.
* Infraestrutura de rede ou equipamentos destinados ao prédio **CT-09 (Sala 101)** — este projeto concentra-se exclusivamente no **Laboratório CT-12**.
* Contratação de link de internet externa com operadoras ou licenças de softwares proprietários pagos.

---

## 5. Solução Proposta (Visão Geral)

### Resumo da Arquitetura
Na prática, a nova rede do Laboratório CT-12 funciona de maneira organizada e setorizada, separando fisicamente e logicamente cada função dentro de um **Rack de Piso 32U** instalado no fundo da sala:

* **Porta de Entrada Protegida:** Toda comunicação que entra ou sai do laboratório passa por um equipamento dedicado de segurança na borda, recebendo o enlace em fibra óptica do prédio e bloqueando acessos externos indesejados.
* **Coração Local de Alta Capacidade:** Um núcleo central interliga o **Servidor Físico do Solist** (instalado dentro do próprio rack) a três distribuidores dedicados às bancadas, eliminando pontos únicos de saturação e deixando cerca de 30% das portas livres para crescimento futuro.
* **Separação por Zonas de Uso:** A rede divide automaticamente o tráfego em ambientes isolados — um espaço exclusivo para a administração técnica, um espaço protegido para o servidor do **Solist**, a rede cabeada dedicada às 48 estações de pesquisa e uma rede Wi-Fi isolada para dispositivos móveis durante seminários e oficinas.
* **Acesso Imediato nas Bancadas:** Os pesquisadores abrem o **Solist** diretamente pelo navegador de cada computador, utilizando mouse óptico de precisão, teclado completo e fone de ouvido estéreo individual, sem precisar instalar programas adicionais nem criar contas comerciais.

### Benefícios Diretos
* **Segurança:** O isolamento entre áreas impede que computadores de usuários ou celulares no Wi-Fi acessem as configurações dos equipamentos de rede ou o gerenciamento interno do servidor, enquanto a proteção de borda mantém os dados das oficinas 100% restritos ao ambiente acadêmico.
* **Velocidade:** Como o servidor está fisicamente dentro da mesma sala e conectado por ligações de alta capacidade, o carregamento da plataforma e a resposta durante as simulações simultâneas ocorrem de forma instantânea, sem atrasos perceptíveis.
* **Escalabilidade:** A adoção do Rack de Piso 32U e a distribuição das 48 bancadas em múltiplos switches deixam espaço físico, capacidade elétrica e portas sobressalentes para incorporar novas estações, servidores adicionais ou novos projetos de pesquisa do grupo.
* **Facilidade de Gerenciamento:** A administração centralizada dos equipamentos de rede, somada à implantação automatizada do **Solist**, permite monitorar o laboratório em tempo real, restaurar o serviço em poucos minutos e manter toda a operação padronizada.

---

## 6. Estrutura do Repositório

| Diretório / Arquivo | Conteúdo |
| :--- | :--- |
| [`MANUAL-EXECUTIVO.md`](./MANUAL-EXECUTIVO.md) | Documento comercial e executivo do **Solist** voltado à coordenação do grupo de pesquisa e ao setor de compras, com link para teste na nuvem. |
| [`/docs`](./docs/) | Documentação técnica completa: [`projeto-fisico.md`](./docs/projeto-fisico.md), [`projeto-logico.md`](./docs/projeto-logico.md), [`bom.md`](./docs/bom.md), plantas, diagramas versionados e planilha orçamentária (PNCP). |
| [`/iac`](./iac/) | Manual técnico de implantação e arquivos de automação para subir o ambiente do **Solist** de forma padronizada. |
| [`/landing-page`](./landing-page/) | Wiki da solução, guia passo a passo de instalação em Ubuntu, roteiro de comandos básicos de teste e vídeo de demonstração. |