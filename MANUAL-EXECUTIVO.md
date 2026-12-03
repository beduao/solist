# 📘 Manual Executivo: Solist

> **Empresa Fornecedora:** Beatriz Oliveira Eduão  
> **Categoria do Serviço:** Plataforma Interativa Local de Simulação Socioeconômica e Práxis Pedagógica  
> **Modelo de Implantação:** Instalação Local (na infraestrutura do cliente) realizada pela nossa equipe

---

## 1. O que é e para que serve?

O **Solist** é uma plataforma interativa multiusuário instalada diretamente na rede interna do laboratório para apoiar grupos de pesquisa e docentes das áreas de **Teoria Crítica, Pedagogia, Arte, Cultura, Educação e Educação Física** na realização de oficinas críticas, simulações coletivas e debates sobre cultura digital, escassez de recursos e relações sociais, com total autonomia, privacidade e controle local.

A plataforma opera sobre um contraste pedagógico direto: enquanto a experiência interativa na tela reproduz dinâmicas de hipercompetição, disputa por recursos limitados e individualismo (oferecendo material concreto para análise crítica em sala), toda a infraestrutura que sustenta a ferramenta é mantida localmente de forma colaborativa, transparente e livre de exploração comercial por grandes corporações de tecnologia.

**Principais benefícios para o grupo de pesquisa e para a instituição:**
- **Autonomia e Privacidade Total:** Todo o funcionamento ocorre dentro do próprio Laboratório CT-12, sem depender de internet externa para realizar as oficinas, sem anúncios, sem exigência de contas comerciais e sem envio de dados dos participantes para servidores de terceiros.
- **Transparência e Software Livre:** O **Solist** é distribuído como software livre sob a licença pública **GPL-3.0**, mantendo um link discreto no rodapé para acesso aberto ao código-fonte e auditoria pela comunidade acadêmica — reforçando o compromisso com a autonomia tecnológica e a produção coletiva do conhecimento.
- **Coerência Pedagógica e Mediação em Sala:** Permite que até 48 participantes vivenciem simultaneamente a mesma dinâmica interativa em tempo real, facilitando o debate imediato conduzido pela coordenação sobre relações sociais, competitividade e produção coletiva da cultura.
- **Velocidade Instantânea sem Travamentos:** Por rodar fisicamente na rede cabeada do laboratório, o sistema elimina atrasos e quedas comuns em plataformas da internet, garantindo fluidez mesmo com todas as estações conectadas ao mesmo tempo.
- **Controle e Segurança para o Laboratório:** A rede é organizada em áreas separadas, protegendo o servidor e os equipamentos centrais contra acessos indevidos e mantendo o ambiente estável para o uso contínuo por diferentes turmas e pesquisadores.

---

## 2. Como funciona a contratação e implantação local

Diferente de sistemas comerciais que cobram mensalidades recorrentes em nuvem e impõem regras externas, o **Solist** é implantado **dentro da estrutura física do seu laboratório**, garantindo independência financeira e velocidade máxima na rede interna:

1. **Aquisição dos Equipamentos:** A instituição providencia o servidor local, os equipamentos de rede e as estações de trabalho conforme a lista de compras simplificada na tabela abaixo.
2. **Instalação Chave na Mão:** A equipe técnica de **Beatriz Oliveira Eduão** executa toda a montagem do rack, a configuração dos equipamentos de rede, as regras de proteção interna e a instalação completa do **Solist** no servidor local, entregando tudo testado e pronto para uso.
3. **Acesso Interno Simplificado:** Após a entrega, pesquisadores, estudantes e coordenação acessam o **Solist** diretamente pelo navegador de qualquer computador do laboratório (ou via rede Wi-Fi dedicada em oficinas), sem precisar instalar programas extras em cada máquina.

---

## 3. Lista de Compras: Equipamentos Necessários (Infraestrutura Local)

Para que nossa equipe instale o **Solist** e o Laboratório CT-12 opere com as 48 estações simultâneas sem lentidão, a instituição precisará disponibilizar a seguinte estrutura física local:

| Equipamento | Especificação Mínima (Para Cotação) | Obrigatório? | Para que serve na solução? |
| :--- | :--- | :---: | :--- |
| **Servidor Local Dedicado (Padrão Rack)** | Servidor de rack com processador de 6 a 8 núcleos, 32 GB de memória RAM, 2 discos SSD de 480 GB com espelhamento de segurança e placa de rede dupla de alta velocidade | Sim | **Equipamento principal** onde o Solist será instalado e onde todas as simulações simultâneas serão processadas localmente. |
| **Roteador / Proteção de Borda Corporativo** | Roteador corporativo com proteção integrada contra invasões, suporte a entrada em fibra óptica e gerenciamento centralizado | Sim | Controla a entrada e saída de dados do laboratório e protege o sistema contra acessos externos não autorizados. |
| **Distribuidor Central e Switches de Rede (4 unidades)** | 4 equipamentos gerenciáveis de 24 portas de alta velocidade (sendo 1 com alimentação integrada para Wi-Fi e conexões de alta capacidade entre eles) | Sim | Interligam as 48 mesas do laboratório ao servidor com margem de expansão e mantêm a rede rápida e organizada por setores. |
| **Ponto de Acesso Wi-Fi de Teto e Controladora** | 1 antena Wi-Fi corporativa de teto de nova geração + 1 unidade controladora de gerenciamento local | Recomendado | Oferece conexão sem fio estável e isolada para notebooks e celulares durante seminários e oficinas, além de centralizar a gestão da rede. |
| **Rack de Piso Fechado (32U) e Terminação Óptica** | Armário metálico de piso padrão 19 polegadas (32U de altura, 80 cm de profundidade), kit de ventilação, caixa de terminação de fibra e régua de 8 tomadas | Sim | Abriga, refrigera e protege fisicamente com chave o servidor, os equipamentos de rede e a bateria de emergência. |
| **Nobreak Senoidal de Rack (3000VA)** | Nobreak profissional de onda senoidal pura, potência de 3000VA, modelo para fixação na base do rack (compatível com rede 127V) | Sim | Mantém o servidor e a rede funcionando durante oscilações ou quedas de energia elétrica, evitando interrupção brusca das oficinas e danos aos equipamentos. |
| **Estações de Trabalho dos Participantes (48 conjuntos + 2 de reserva)** | Computador desktop (processador intermediário atual, 8 GB a 16 GB de RAM, SSD 256 GB), monitor Full HD de 23,8", teclado com fio, mouse óptico com fio e fone de ouvido estéreo com fio | Sim | Equipamentos das 47 bancadas de pesquisadores e 1 bancada da coordenação. O mouse de precisão e o fone estéreo individual são essenciais para a interação fluida e silenciosa em sala. |
| **Cabeamento Estruturado da Sala** | 3 caixas de cabo de rede Cat6 (915 m), 48 tomadas de rede nas bancadas, 3 painéis de manobra, 100 cabos de conexão (patch cords) + 6 de reserva, eletrodutos e certificação dos 49 pontos | Sim | Leva a rede do rack até cada uma das 48 bancadas e ao ponto Wi-Fi do teto, com qualidade testada e certificada ponto a ponto. |
| **Projetor Multimídia de Teto** | Projetor Full HD de alta luminosidade (mínimo 3500 ANSI Lumens), suporte de teto e cabo HDMI de 15 m (itens orçados separadamente) | Recomendado | Instalado no teto e ligado por cabo HDMI à mesa da coordenação, para que a coordenação projete instruções, análises e conduza os debates coletivos após as dinâmicas. |

> **Resumo para o Setor de Compras:** Todo o investimento de tecnologia é orçado do zero e concentra-se na aquisição de **1 servidor local, 1 conjunto de equipamentos ativos de rede (roteador, 4 switches, antena Wi-Fi e controladora), 1 rack de piso 32U com nobreak, 48 estações completas com periféricos (+ 2 de reserva), o cabeamento estruturado completo da sala (cabos, tomadas, eletrodutos e certificação dos 49 pontos) e 1 projetor de teto com suporte e cabo HDMI**. **Valor total estimado: R$ 261.010,59**, sendo **R$ 85.640,13 em infraestrutura de rede e servidor** (ativos, servidor, rack, energia e cabeamento) e **R$ 175.370,46 em estações de trabalho e sala** (computadores, periféricos e projetor) — quem já possui as estações investe apenas na primeira parte. Valores com base em atas de registro de preços vigentes no PNCP (consulta em 02/12/2026; detalhamento em [`docs/bom.md`](./docs/bom.md)).

---

## 4. Acesso à Versão de Demonstração na Nuvem (Test Drive)

Antes de adquirir os equipamentos ou agendar a instalação local no Laboratório CT-12, a coordenação do grupo pode testar todas as funcionalidades do **Solist** através do nosso ambiente de demonstração hospedado na nuvem:

- 🎥 **Vídeo de Demonstração (5 minutos):** [Assistir à apresentação do Solist no YouTube](https://www.youtube.com/watch?v=iFnnha_K68s)
- **Link de Acesso (Nuvem):** [http://ec2-34-203-223-38.compute-1.amazonaws.com](http://ec2-34-203-223-38.compute-1.amazonaws.com)
- **Acesso:** direto pelo navegador — não há login, cadastro nem senha.

### Roteiro de Avaliação Rápida (3 minutos):
1. **Tela Inicial e Acesso Democrático:** Ao abrir o link no navegador, observe a tela inicial do **Solist** — o ingresso ocorre em segundos, sem exigir cadastro comercial, assinatura paga ou coleta de dados pessoais dos participantes.
2. **Simulação Prática (Escassez e Competição):** Escolha um apelido e clique em **Jogar Solo** para entrar na arena interativa. Movimente-se pelo cenário, colete recursos limitados e observe como a redução progressiva do espaço induz a disputa direta entre os participantes — elemento central para as discussões pedagógicas.
3. **Teste Coletivo em Tempo Real:** Abra o mesmo link em um segundo computador ou convide outro pesquisador para entrar simultaneamente. Observe a resposta imediata dos comandos em tempo real, demonstrando o desempenho que a plataforma entregará em escala para toda a turma na rede interna do laboratório.

*(Nota: Este ambiente na nuvem é exclusivo para avaliação prévia.)*

---

## 5. Suporte e Implantação

- **Empresa Responsável:** Beatriz Oliveira Eduão
- **Consultora Técnica:** Beatriz Oliveira Eduão
- **Prazo de Instalação Local:** 2 a 3 dias úteis após a entrega e montagem física dos equipamentos no Laboratório CT-12