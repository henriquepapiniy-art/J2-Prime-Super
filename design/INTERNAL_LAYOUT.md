# Arquitetura interna — J2-Prime-Super

**Revisão:** 0.1 — layout conceitual, não dimensionado  
**Estado:** estudo preliminar; nenhuma peça ou interface foi validada fisicamente.

## Objetivo

Organizar os subsistemas internos de um aparelho novo com identidade visual inspirada no Galaxy J2 Prime. O desenho não pressupõe que a placa original do J2 Prime aceite os componentes pretendidos.

## Empilhamento proposto (frente → traseira)

1. **Conjunto frontal:** vidro de proteção, painel AMOLED/touch e moldura de suporte. A posição do leitor biométrico sob a tela depende de um painel/controlador compatível.
2. **Estrutura intermediária:** midframe rígido com pontos de fixação, isolamento elétrico e passagens para cabos flex. Deve proteger o painel e oferecer apoio mecânico sem pressionar a bateria.
3. **Placa principal:** região superior-central, com SoC, LPDDR, UFS, PMIC, modem/RF e conectores FPC. A posição final depende do desenho da placa de referência e dos requisitos de antena.
4. **Conjunto de câmeras traseiras:** no topo, com suportes independentes, folga óptica e proteção contra poeira. Sensores e lentes ainda não foram escolhidos.
5. **Bateria:** região central-inferior, em compartimento próprio, sem perfurações ou parafusos sobre a célula. Volume, formato e tensão dependem de uma bateria certificada e de seu circuito de proteção.
6. **Áudio inferior:** alto-falante, microfone principal, USB-C e conector P2 em uma subplaca inferior; a separação acústica e a vedação serão definidas depois.
7. **Áudio superior:** auricular/alto-falante secundário e microfone auxiliar, se o desenho acústico permitir.
8. **Antenas:** áreas de antena nas extremidades superior e inferior, afastadas de metal, bateria e elementos de blindagem conforme o projeto RF. NFC exige uma bobina e área próprias.
9. **Expansão lateral:** bandeja SIM/microSD com acesso externo e cabo/conector até a placa. O suporte a cartões de 2 TB depende do controlador, firmware e cartão compatível.
10. **J2 IceCore:** espalhador térmico em grafite/cobre entre a região do SoC e uma área maior do chassi. Deve ter barreira térmica para não transferir calor à bateria nem criar pontos quentes na tela. Câmara de vapor só será considerada após cálculo e medição.

## Mapa funcional das zonas

| Zona | Componentes | Regras de projeto |
|---|---|---|
| Superior | Câmeras, placa principal, antenas RF, auricular | Reservar caminho óptico e zonas RF; não colocar metal aleatoriamente |
| Central | SoC/PMIC, espalhador térmico, bateria | Isolar bateria; controlar pressão e temperatura |
| Inferior | Subplaca, USB-C, P2, alto-falante, microfone | Aberturas alinhadas; proteção contra poeira e líquido |
| Lateral | SIM/microSD, botões, antenas auxiliares | Flex com raio de curvatura adequado e sem esmagamento |
| Frontal | AMOLED/touch, biometria | Folgas uniformes; não pressionar o painel |

## Caminhos de interconexão

- Placa principal ↔ subplaca inferior: flex dedicado para USB, áudio e antenas conforme arquitetura escolhida.
- Placa principal ↔ câmeras: flexes separados e comprimentos definidos pelos módulos reais.
- Placa principal ↔ display/touch: flex do painel com conector e pinout do fornecedor.
- Bateria ↔ circuito de proteção/PMIC: conexão protegida, dimensionada e revisada por profissional qualificado.
- Antenas ↔ modem/RF: cabos coaxiais e conectores RF especificados pelo fornecedor da plataforma.

## Regras de segurança e fabricação

- Não usar bateria improvisada, não perfurar, dobrar, comprimir ou soldar diretamente em célula Li-ion.
- Não desenhar parafusos, postes ou recortes sobre a área da bateria.
- Não aplicar calor de retrabalho nem energizar um protótipo com bateria instalada sem revisão profissional.
- USB-C de até 100 W é apenas uma meta: requer negociação USB-PD/PPS, controlador, proteção, cabos e projeto térmico compatíveis. Não significa que a bateria possa receber essa potência continuamente.
- O layout de antenas, RF, NFC e carregamento Qi precisa ser validado em conjunto; bobina Qi e blindagens podem interferir entre si.
- As dimensões serão congeladas somente depois de obter desenhos técnicos reais do display, bateria, câmeras, conectores e plataforma principal.

## Próximas tarefas

1. Definir envelope externo e espessura-alvo do aparelho.
2. Obter dimensões e desenhos mecânicos dos módulos candidatos.
3. Criar modelo paramétrico no FreeCAD com componentes simplificados.
4. Verificar interferências, folgas, manutenção e caminho térmico.
5. Revisar o projeto com profissionais de eletrônica, RF e segurança de baterias.

**Aviso:** este documento descreve uma distribuição conceitual. Não é instrução de montagem, esquema elétrico, projeto de PCB nem autorização para fabricar ou energizar o aparelho.
