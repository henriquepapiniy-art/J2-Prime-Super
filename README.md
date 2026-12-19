# J2-Prime-Super

Projeto experimental de um smartphone único inspirado no Samsung Galaxy J2 Prime.

**Status:** estudo de viabilidade e arquitetura; não é um projeto validado para fabricação. Trata-se de um novo aparelho com design inspirado no J2 Prime, não de uma simples troca da placa original.

## Especificações desejadas

| Subsistema | Meta | Situação |
|---|---|---|
| SoC | Snapdragon 8 Gen 3 | Plataforma/ODM e documentação licenciada necessários |
| RAM | 16 GB LPDDR5X | Depende do SoC e do layout |
| Armazenamento | 512 GB UFS 4.0 | Compatibilidade a validar |
| Tela | AMOLED 5 polegadas Full HD | Dimensões e interface a validar |
| Bateria | 5.000 mAh | Volume e proteção a validar |
| Câmeras | 108 MP traseira / 40 MP frontal | Sensores, óptica e ISP a validar |
| USB-C | Até 100 W pretendidos | USB-PD/PPS, energia e térmica a projetar |
| Sem fio | Qi | Bobina, blindagem e certificação |
| Conectividade | 5G, Wi-Fi 6, Bluetooth, NFC | Modem, RF, antenas e certificações |
| Expansão | microSD até 2 TB pretendidos | Controlador e firmware a validar |
| Áudio | Estéreo, P2 3,5 mm, microfones duplos | Codec e espaço mecânico a validar |
| Biometria | Leitor sob a tela | Painel e controlador a validar |
| Refrigeração | J2 IceCore passivo | Estudo térmico necessário |
| Sistema | Android personalizado | BSP, drivers e bootloader a validar |

## Limites técnicos

- Snapdragon 8 Gen 3 é um componente BGA de plataforma móvel, não um módulo genérico que possa ser instalado em qualquer placa.
- A placa exige PMIC, memória suportada, armazenamento, modem/RF, antenas, gerenciamento de energia, firmware de inicialização e drivers compatíveis.
- Documentação, BSP e acesso a componentes podem depender de acordos com Qualcomm, ODMs ou fornecedores autorizados.
- As metas de tela, bateria, câmeras e carregamento podem não caber na carcaça original.
- Não energizar nem montar componentes sem projeto elétrico, proteção de bateria e revisão técnica.

## Pastas

- docs: requisitos, estado e viabilidade.
- hardware: arquitetura de hardware.
- cooling: conceito J2 IceCore.
- design: requisitos mecânicos.
- software: plano Android.
- bom: lista preliminar de materiais.

## Marcos

1. Congelar requisitos.
2. Verificar dimensões e interfaces reais.
3. Escolher plataforma de desenvolvimento documentada.
4. Criar protótipo mecânico sem bateria energizada.
5. Avaliar placa, energia, RF e software.

Este repositório é documentação de pesquisa; não contém esquemático, Gerber ou firmware de produção.
