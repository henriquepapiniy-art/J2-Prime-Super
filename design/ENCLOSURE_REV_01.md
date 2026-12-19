# Carcaça e empacotamento 3D — revisão 0.1

## Entrega desta revisão

Foi criado `J2PS_Enclosure_Concept.scad`, um modelo paramétrico de estudo para abrir no OpenSCAD. Ele representa o envelope externo, uma abertura frontal simplificada e blocos de volume para placa principal, bateria, subplaca, câmeras e espalhador térmico.

## Dimensões de partida (provisórias)

| Parâmetro | Valor inicial | Estado |
|---|---:|---|
| Largura externa | 76 mm | hipótese para estudo |
| Altura externa | 151 mm | hipótese para estudo |
| Espessura externa | 10,5 mm | hipótese para estudo |
| Raio de canto | 9 mm | hipótese para estudo |
| Abertura frontal | 68 × 139 mm | placeholder, não é dimensão de painel |

Esses números servem somente para visualizar proporções e organizar volumes. Não foram medidos na carcaça nem derivados de desenhos técnicos dos componentes. Não devem ser usados para impressão de uma peça funcional ou compra de tela/bateria.

## Como visualizar

1. Abra o arquivo `J2PS_Enclosure_Concept.scad` no OpenSCAD.
2. Use Preview (F5) para visualizar e Render (F6) apenas quando necessário.
3. Edite os parâmetros no início do arquivo para estudar largura, altura e espessura.
4. Ative `show_back_cover = true` para visualizar uma tampa traseira conceitual.
5. Ajuste `explode` para separar visualmente as camadas durante a inspeção.

## O que ainda falta para virar CAD mecânico real

- Desenho técnico do display e da tela touch, incluindo flex e conectores.
- Dimensões, envelope de segurança e especificação da bateria certificada.
- Desenhos dos módulos de câmera, conectores, alto-falantes, microfones e bandeja.
- Plataforma/placa principal real, incluindo zonas de antena e keep-outs.
- Folgas de montagem, tolerâncias, parafusos, encaixes, vedação e materiais.
- Simulação térmica e revisão de segurança por profissionais qualificados.

## Restrições importantes

O modelo é um mock-up paramétrico para estudo de espaço, não uma carcaça pronta para fabricação. Os blocos internos não representam dimensões reais nem pinagens. Não imprimir, instalar componentes ou energizar hardware com base somente neste arquivo. A bateria deve permanecer sem perfurações, compressão ou calor de processo.

## Próxima revisão

Substituir os blocos genéricos por modelos de componentes com desenhos técnicos verificáveis; então revisar interferências, espessuras, suportes, acesso a conectores e manutenção.
