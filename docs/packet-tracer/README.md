# Simulação no Cisco Packet Tracer — Laboratório CT-12

Topologia lógica do projeto montada no **Cisco Packet Tracer 8.2.2**.

- Arquivo do simulador: [`../imagens/projeto-logico-ct12-2026-12-02.pkt`](../imagens/projeto-logico-ct12-2026-12-02.pkt)
- Imagem: [`../imagens/projeto-logico-ct12-2026-12-02.png`](../imagens/projeto-logico-ct12-2026-12-02.png)
- Configuração de cada equipamento (texto para colar na aba CLI): `ISP.txt`, `FW-BORDA.txt`, `CORE-L3.txt`, `SW-ACESSO-01.txt`, `SW-ACESSO-02.txt`, `SW-ACESSO-03.txt`

## Equivalência dos equipamentos

O Packet Tracer não tem os modelos TP-Link especificados no projeto; cada um foi representado por um equivalente Cisco com as mesmas funções.

| No projeto real | No Packet Tracer | Nome na topologia | Camada |
| :--- | :--- | :--- | :--- |
| TP-Link ER8411 | Cisco ISR4331 | `FW-BORDA` | Borda / Perímetro |
| TP-Link SG3428X (L3) | Cisco 3650-24PS | `CORE-L3` | Core / Distribuição (núcleo colapsado) |
| TP-Link SG3428X ×2 e SG3428XMP | Cisco 2960-24TT ×3 | `SW-ACESSO-01/02/03` | Acesso |
| TP-Link EAP653 (`WF01`) | AccessPoint-PT | `AP-WF01` | Acesso (Wi-Fi) |
| TP-Link OC200 | Server-PT | `OC200` | VLAN 10 |
| Servidor físico do Solist | Server-PT (HTTP + DNS) | `SRV-SOLIST` | VLAN 20 |
| 48 estações (`1201`–`1248`) | 1 PC por switch + mesa `1237` | `PC-1201`, `PC-1217`, `PC-1233`, `PC-1237-COORD` | VLAN 30 |
| Provedor / Internet | Cisco 2911 + Server-PT | `ISP`, `INTERNET` | Externa (simulada) |

## Endereços usados só na simulação

| Item | Endereço |
| :--- | :--- |
| WAN (FW-BORDA ↔ ISP) | `203.0.113.1/30` ↔ `203.0.113.2/30` |
| Servidor externo de teste | `198.51.100.10/24` (gateway `198.51.100.1`) |
| Usuário/senha dos ativos (apenas no simulador) | `admin` / `Solist@CT12` |

Os demais endereços seguem o plano do [`projeto-logico.md`](../projeto-logico.md).

## Onde cada regra de firewall foi implementada

| Regras | Equipamento | Implementação |
| :--- | :--- | :--- |
| R01, R02, R03, R07, R09 | `CORE-L3` | ACL `ACL-USUARIOS` (entrada na SVI `Vlan30`) e `ACL-WIFI` (entrada na SVI `Vlan40`) |
| R08 | `CORE-L3` | `ACL-WIFI` bloqueia `10.12.30.0/24` |
| R05 | `CORE-L3` | ACL `ACL-SERVIDORES` (entrada na SVI `Vlan20`) |
| R06 | `CORE-L3` | Saída para a WAN liberada só na `ACL-USUARIOS` (VLAN 30) |
| R04 | todos | VLAN 10 sem filtro; ativos aceitam gerência apenas por SSH (`transport input ssh`) |
| R10 | `FW-BORDA` | ACL `ACL-WAN-IN` na entrada da WAN (só respostas entram) + NAT/PAT sem redirecionamento de portas |

## Testes

Testes 1 a 10 executados e confirmados em 02/12/2026; 11 e 12 validam os ajustes de R06 e R10.

| # | Origem | Teste | Resultado esperado | Regra |
| :---: | :--- | :--- | :--- | :---: |
| 1 | PC-1201 | `ipconfig` | IP por DHCP na faixa `10.12.30.50`–`.150`, gateway `10.12.30.1` | R03 |
| 2 | PC-1201 | Navegador `http://solist.ct12.local` | Página do Solist abre | R01 |
| 3 | PC-1201 | `ping 10.12.20.10` | Responde | R02 |
| 4 | PC-1201 | `ping 10.12.10.11` | Bloqueado | R07 |
| 5 | PC-1201 | `ssh -l admin 10.12.20.10` | Bloqueado | R09 |
| 6 | PC-1201 | Navegador `http://198.51.100.10` | Abre (saída com NAT) | R06 |
| 7 | PC-ADMIN | `ssh -l admin 10.12.10.11` | Acesso ao SW-ACESSO-01 | R04 |
| 8 | NOTEBOOK-WIFI | DHCP | IP `10.12.40.x`, gateway `10.12.40.1` | R03 |
| 9 | NOTEBOOK-WIFI | `ping 10.12.30.37` | Bloqueado | R08 |
| 10 | NOTEBOOK-WIFI | Navegador `http://solist.ct12.local` | Página do Solist abre | R01 |
| 11 | NOTEBOOK-WIFI | Navegador `http://198.51.100.10` | Bloqueado | R06 (só VLAN 30) |
| 12 | INTERNET | `ping 203.0.113.1` | Bloqueado | R10 |

## Limitações do simulador

- Os enlaces 10G SFP+ em fibra aparecem como 1G em cobre.
- O AccessPoint-PT não marca VLANs: a porta do `WF01` fica em acesso na VLAN 40. No projeto real ela é trunk (gerência na VLAN 10 e SSID na VLAN 40).
- O Server-PT não faz LACP: o servidor aparece com um único cabo (no real, 2 portas agregadas).
- O 3650 do Packet Tracer não aceita `switchport trunk encapsulation dot1q` (só trabalha com 802.1Q), por isso o comando não aparece na configuração.
