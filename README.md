# Animal Rescue Expedition

Jogo 2D de puzzle-adventure educativo em que você controla **Tommy**, um jovem explorador que ajuda animais e registra espécies no diário.

Desenvolvido em **Godot 4.6** (GDScript), para PC (Windows), com teclado.

## O que tem no jogo

- **Tela inicial** com Jogar, Como jogar, Diário e Sair
- **Fase 1 — Floresta:** ajude a tartaruga montando uma ponte de exatamente 6 m
- **Fase 2 — Montanhas:** ajude a cabra-montesa equilibrando pesos (g e kg) na gangorra
- **Câmera (F)** e **diário (J)** com fichas das espécies
- **Pausa (Esc)** e tela de expedição concluída

## Como executar

### Requisitos

- [Godot 4.6](https://godotengine.org/download) (versão **Standard** ou **.NET**; o projeto usa GDScript)
- Windows (testado neste ambiente)

### Passos

1. Clone o repositório:

```bash
git clone https://github.com/gabrielgbosco/animal-rascue-expedition.git
cd animal-rascue-expedition
```

2. Abra o **Godot 4.6**.
3. Em **Import**, escolha a pasta do projeto (o arquivo `project.godot`).
4. Clique em **Import & Edit**.
5. Aperte **F5** (ou o botão Play) para rodar.

A cena principal é `scenes/start.tscn` (tela inicial).

> Se o Godot pedir para escolher a versão do projeto, use **4.6**.

## Controles

| Tecla | Ação |
|---|---|
| **A** / **D** (ou setas) | Andar |
| **Espaço** (ou **W** / seta ↑) | Pular |
| **E** | Interagir (pegar, largar, construir, ajudar) |
| **F** | Fotografar um animal na tela |
| **J** | Abrir o diário do explorador |
| **Esc** | Pausar |

## Como jogar (resumo)

1. Na tela inicial, clique em **Jogar**.
2. Leia o quadro de objetivo da fase e confirme.
3. Explore o cenário, use **E** nos objetos e resolva o desafio.
4. Ao terminar, veja a ficha do animal e avance para a próxima fase (ou conclua a expedição).

Dica: na Fase 2 a HUD **não** mostra os totais de peso — some as pedras (lembre: **1 kg = 1000 g**).

## Documentação

- GDD (markdown): [`docs/GDD.md`](docs/GDD.md)

## Licença / uso acadêmico

Projeto acadêmico (Engenharia de Software). Sem monetização.
