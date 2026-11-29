# GAME DESIGN DOCUMENT (GDD)

# Animal Rescue Expedition

**Curso:** Engenharia de Software  
**Disciplina:** Projeto de Aprendizagem Colaborativa Extensionista III  
**Turma:** T2ESOFT03NA  
**Integrante:** Gabriel Grabowski Bosco  

**Versão do documento:** 1.1 (novembro/2026)

---

## 1. HIGH CONCEPT

### Resumo do Jogo

Animal Rescue Expedition é um jogo sério do gênero Puzzle Adventure 2D, desenvolvido para estudantes de 12 a 16 anos. O jogador assume o papel de Tommy, um jovem explorador que viaja por habitats naturais para ajudar animais a superar desafios do cotidiano. Cada fase apresenta um problema diferente, cuja solução depende da interação com o ambiente. Nas duas fases do jogo, a solução usa medidas de comprimento (metros) e de massa (gramas e quilogramas).

Ao concluir cada missão, o jogador desbloqueia a ficha completa do animal ajudado, com informações reais obtidas em fontes científicas, incentivando o aprendizado sobre biodiversidade e preservação da fauna.

O aprendizado acontece de forma integrada à jogabilidade, sem interromper a experiência com perguntas ou exercícios tradicionais. O objetivo central do projeto é a aventura de ajudar animais e o aprendizado sobre a fauna; Grandezas e Medidas entram como mecânica dos quebra-cabeças.

### Diferencial Principal

O principal diferencial é a combinação de aventura de campo com ciência: o jogador fotografa os animais com a câmera, registra as espécies no diário do explorador e só completa a ficha de cada animal depois de ajudá-lo. Os conceitos de medidas são usados como parte da resolução dos quebra-cabeças, e não como questionário ou múltipla escolha.

### Experiência Principal

A experiência do jogador é baseada em exploração, observação e resolução de problemas.

Cada fase ocorre em um habitat natural diferente. Ao iniciar uma missão, o jogador encontra um animal que precisa de ajuda. Para solucionar o problema, explora o cenário, carrega objetos, constrói caminhos e equilibra pesos. Os desafios aumentam de complexidade entre a Fase 1 e a Fase 2.

Ao finalizar cada missão, a ficha do animal é completada no diário e a próxima fase é liberada. Depois da segunda fase, o jogo mostra a tela de expedição concluída.

### Público-Alvo

O jogo é destinado principalmente a estudantes entre 12 e 16 anos, correspondentes aos anos finais do Ensino Fundamental.

Também pode ser utilizado como ferramenta complementar por professores em atividades em sala de aula ou em laboratórios de informática, inclusive para trabalhar fauna e biodiversidade.

O projeto foi desenvolvido pensando em jogadores casuais: controles simples, interface intuitiva e mecânicas de fácil compreensão.

---

## 2. VISÃO GERAL DO PROJETO

### Gênero

Puzzle Adventure 2D

O jogo combina exploração de cenários com resolução de quebra-cabeças baseados em interação com objetos do ambiente.

### Subgênero

- Serious Game
- Educacional
- Puzzle
- Exploração

Embora possua finalidade educativa, o projeto prioriza o entretenimento: o conteúdo sobre a fauna e, nas fases, também sobre medidas é aprendido durante a jogabilidade.

### Plataforma

PC (Windows), com teclado. Os botões dos menus também respondem ao mouse.

**Engine:** Godot 4.6 (GDScript).

### Público-Alvo

- Estudantes de 12 a 16 anos;
- Ensino Fundamental II;
- Professores que desejam utilizar jogos digitais como ferramenta complementar;
- Jogadores casuais interessados em jogos de exploração e quebra-cabeças.

### Classificação Indicativa

Livre

O jogo não apresenta violência, linguagem imprópria, conteúdo sexual ou qualquer outro elemento inadequado para menores de idade.

### Monetização

O projeto possui finalidade exclusivamente acadêmica e educacional.

Não há sistema de monetização, compras internas, anúncios ou conteúdo pago.

### Número de Jogadores

Single Player (1 jogador)

Toda a experiência foi projetada para um único jogador.

### Status do Projeto

O projeto foi desenvolvido como atividade da disciplina. Foi entregue:

- este GDD;
- versão jogável em Godot com duas fases (Floresta e Montanhas);
- tela inicial, menu de pausa e tela final;
- câmera e diário do explorador;
- 58 testes automatizados (regras, fluxo das fases, diário e telas).

---

## 3. PILARES DE DESIGN

Os pilares de design orientam as decisões do jogo. Toda mecânica, fase, interface ou elemento visual deve fortalecer esses pilares.

### Pilar 1 — Exploração e Descoberta

A exploração é o principal elemento da experiência do jogador.

Cada fase representa um habitat diferente. O jogador não recebe imediatamente a solução do desafio; antes, observa o cenário, identifica os elementos disponíveis e compreende como o ambiente funciona.

A exploração incentiva a curiosidade e evita que a jogabilidade se torne repetitiva.

**Influência no jogo:** organização das fases; disposição dos objetos interativos; descoberta dos animais; desbloqueio das fichas; progressão entre as fases.

**Exemplos:** explorar a floresta até encontrar a tartaruga; observar o rio antes de construir a ponte; descobrir como alcançar a plataforma alta na fase das Montanhas.

### Pilar 2 — Aprendizagem Integrada

O aprendizado acontece naturalmente durante a resolução dos desafios. O conteúdo de medidas é uma mecânica das fases, e o aprendizado sobre os animais acontece pela câmera, pelo diário e pelas fichas.

Em nenhum momento o jogo apresenta uma tela perguntando qual é a resposta correta.

**Exemplos:** somar o comprimento dos troncos para fechar a ponte; somar os pesos das pedras para levantar a rampa da cabra.

### Pilar 3 — Resolução de Problemas

Cada fase apresenta um problema diferente. Não existe apenas um objeto interativo, mas um conjunto de elementos que devem ser observados antes da solução.

O jogador precisa interpretar o ambiente e experimentar possibilidades. Esse processo estimula o raciocínio lógico e a criatividade.

**Exemplos:** coletar troncos e construir a ponte; carregar pedras e equilibrar a gangorra.

### Pilar 4 — Curiosidade Científica

O jogo busca despertar interesse pela biodiversidade.

Cada animal possui uma ficha com informações reais obtidas em fontes científicas e citadas na própria ficha. A ficha completa só é liberada depois que a missão é concluída; antes disso o diário mostra apenas o que o jogador viu (espécie fotografada).

**Exemplos no jogo:** tartaruga e cabra-montesa.

### Pilar 5 — Simplicidade e Acessibilidade

O jogo foi projetado para estudantes entre 12 e 16 anos. As mecânicas são fáceis de aprender. Os controles utilizam teclado e mouse. As interfaces apresentam poucas informações simultaneamente.

**Influência no jogo:** interface, HUD, controles, tutoriais e organização visual.

---

## 4. CORE GAMEPLAY

### O que o jogador faz

O jogador controla Tommy, um explorador que viaja por habitats naturais para ajudar animais a completar tarefas do cotidiano.

Cada fase apresenta um animal diferente e um desafio relacionado ao ambiente onde ele vive. Para resolver esse desafio, o jogador explora o cenário, interage com objetos e aplica conceitos de medidas. Após concluir a tarefa, a ficha do animal é desbloqueada e a próxima fase fica disponível (ou a tela final, depois da última fase).

### Como joga

1. O jogador abre o jogo e vê a tela inicial.
2. Aperta **Jogar** e a Fase 1 é carregada.
3. Um quadro apresenta o objetivo da fase.
4. O jogador explora o cenário e encontra o animal.
5. Interage com os objetos do ambiente.
6. Resolve o puzzle com as mecânicas da fase.
7. O animal completa sua tarefa.
8. A ficha do animal é exibida e registrada no diário.
9. O jogador escolhe **Jogar de novo** ou **Próxima fase**.
10. Após a última fase, a tela final mostra os animais ajudados.

### Objetivo Principal

Completar os desafios de cada habitat ajudando os animais e ampliando o diário de espécies. Os puzzles utilizam conceitos de medidas; o objetivo principal do projeto é a ajuda aos animais e o aprendizado sobre a fauna.

### Fluxograma do Gameplay Principal

```
TELA INICIAL
     │
     ▼
INÍCIO DA FASE (quadro com o objetivo)
     │
     ▼
EXPLORAR O AMBIENTE
     │
     ▼
ENCONTRAR O ANIMAL (e fotografá-lo, se quiser)
     │
     ▼
INTERAGIR COM OS OBJETOS DO CENÁRIO
     │
     ▼
┌──────────► RESOLVER O PUZZLE
│                  │
│        ┌─────────┴─────────┐
│        ▼                   ▼
└── Desafio incompleto   Desafio concluído
    (a HUD orienta)            │
                               ▼
                    ANIMAL REALIZA A TAREFA
                               │
                               ▼
                       FICHA DO ANIMAL
                               │
                     ┌─────────┴─────────┐
                     ▼                   ▼
               Jogar de novo     Próxima fase / Tela final
```

### Exemplo de Gameplay

**Habitat:** Floresta  
**Animal:** Tartaruga  
**Missão:** Atravessar um rio.

O jogador encontra troncos espalhados pelo cenário, cada um com um comprimento escrito (3 m, 3 m e 4 m). O rio exige uma ponte de exatamente 6 m. O jogador coleta os troncos certos e vai até a margem para construir a ponte. Quando o total é 6 m, a ponte aparece, a tartaruga atravessa, a missão termina e a ficha da espécie é mostrada. Se o total passar de 6 m, os troncos voltam para uma nova tentativa.

---

## 5. MECÂNICAS

### 5.1 Movimentação

**Objetivo:** permitir que o jogador explore os habitats e interaja com os elementos do cenário.

O jogo é de plataforma 2D. **A** e **D** (ou as setas) movem o personagem para os lados; **Espaço**, **W** ou a seta para cima fazem o personagem pular. Ao soltar as teclas, o personagem volta à animação Idle.

### 5.2 Interação com objetos

**Objetivo:** permitir que o jogador utilize objetos necessários para resolver os desafios.

1. O jogador se aproxima de um objeto interativo e aparece um aviso com a tecla.
2. Aperta **E**.
3. A ação correspondente é executada.

**Exemplos:** coletar um tronco, construir a ponte, pegar uma pedra, largar uma pedra, ajudar o animal.

**Carregar pedras (Fase 2).** Com uma pedra nas mãos, o jogador anda mais devagar (70% da velocidade) e a tecla **E** passa a largar a pedra. Só dá para largar com os pés no chão. Largada sobre a gangorra, a pedra fica na tábua; em outro lugar, fica no chão.

### 5.3 Resolução de puzzles

1. O jogador observa o problema.
2. Explora o cenário e identifica os objetos disponíveis.
3. Usa os objetos e soma os valores.
4. Quando as condições são atendidas, o puzzle é concluído.

Erros não são punidos com tela de derrota. Na Fase 1, passar do comprimento devolve os troncos para nova tentativa. Na Fase 2, cair no abismo faz Tommy voltar à margem (e a pedra que ele carregava volta ao lugar de origem).

### 5.4 Ajuda ao animal

1. O puzzle é resolvido e o caminho do animal é liberado.
2. O animal executa sua ação: a tartaruga atravessa a ponte; a cabra, ao ser ajudada, desce da plataforma e vai embora.
3. A missão é considerada concluída.

### 5.5 Sistema de curiosidades (ficha do animal)

Ao concluir a missão, uma tela mostra a ficha do animal: imagem, nome popular, nome científico, habitat, alimentação, curiosidade e fonte da informação. A ficha tem dois botões: **Jogar de novo** (recarrega a fase) e **Próxima fase** (ou **Concluir expedição**, na última fase). O animal é registrado como *ajudado* no diário.

### 5.6 Câmera e diário do explorador

A tecla **F** fotografa o animal que estiver na tela. Quando há um animal visível, aparece sobre ele o aviso "Fotografar (F)"; sem animal na tela, o jogo avisa que não há nada para fotografar. A tecla **J** abre o diário, um caderno de duas páginas (A/D ou setas viram a página; J ou Esc fecham).

Cada espécie tem um dos três estados:

| Estado | Como se chega | O que o diário mostra |
|---|---|---|
| Não vista | ainda não encontrada | nome escondido ("???") e foto em silhueta |
| Observada | o jogador a fotografou | nome e foto; uma dica diz que é preciso ajudar o animal para completar a ficha |
| Ajudada | a missão foi concluída | ficha completa, com a fonte |

### 5.7 Mensagens e dicas (HUD)

A HUD mostra o objetivo atual, que muda conforme a situação do jogador, e mensagens curtas de feedback. Exemplos da Fase 1: "Muito bem! Agora vá até a margem do rio e construa a ponte (tecla E)" só aparece com exatamente 6 m; com mais de 6 m aparece "Passou de 6 m (você tem 7 m). Vá até a margem e aperte E para devolver os troncos e tentar de novo". Na Fase 2, a HUD informa se o lado da cabra está subindo ou descendo e avisa quando a rampa chegou à plataforma. A Fase 2 não mostra os totais de peso: o jogador precisa somar sozinho.

### 5.8 Pausa

A tecla **Esc** abre o menu de pausa, com os controles e as opções **Continuar**, **Recomeçar a fase** e **Menu inicial**. A pausa não abre sobre a introdução, a ficha ou o diário.

### 5.9 Progressão entre fases

1. A missão é concluída e a ficha é mostrada.
2. O jogador escolhe a próxima fase ou, depois da última, a tela final.

---

## 6. SISTEMAS

### 6.1 Sistema de missões

Cada fase possui apenas uma missão principal. A missão começa depois do quadro de objetivo. Ao cumprir as condições do desafio, a missão é concluída e a ficha do animal é exibida.

```
Entrar na fase → Ler o objetivo → Resolver o desafio → Missão concluída → Ficha do animal
```

### 6.2 Sistema de progressão

A progressão é linear: Fase 1 (Floresta) → Fase 2 (Montanhas) → tela final.

### 6.3 Sistema de curiosidades

Ao concluir uma missão, uma ficha é adicionada ao diário do jogador.

Cada ficha contém:

- Nome popular
- Nome científico
- Habitat
- Alimentação
- Curiosidade
- Fonte

O jogador consulta as fichas no diário (tecla J, ou botão da tela inicial e da tela final).

### 6.4 Sistema de interação

Objetos interativos possuem uma área de colisão. Quando o jogador entra nessa área, o objeto é destacado e o aviso de interação aparece na tela. Ao pressionar E, a ação é executada.

### 6.5 Sistema de salvamento

O diário é salvo automaticamente a cada mudança (arquivo `journal.json` na pasta de dados do jogo). Cada nova expedição, iniciada pelo botão **Jogar**, começa com o diário em branco. O progresso entre fases não é salvo: as fases são jogadas em sequência.

### 6.6 Fluxo entre telas

Um gerenciador central define a ordem das telas e faz a troca com um fade rápido: **Tela inicial → Fase 1 → Fase 2 → Tela final**. A tela final leva de volta ao início ou a uma nova expedição.

---

## 7. CORE GAME LOOP

```
Explorar
     │
     ▼
Encontrar um Animal
     │
     ▼
Resolver o Desafio
     │
     ▼
Completar a Missão
     │
     ▼
Receber a Ficha do Animal
     │
     ▼
Próxima Fase / Tela Final
     │
     └──────────────┐
                    ▼
                 Explorar
```

**Explorar** — o jogador percorre o habitat observando o ambiente.  
**Encontrar um animal** — cada fase possui um animal que necessita de ajuda (e que pode ser fotografado).  
**Resolver o desafio** — o jogador utiliza os objetos disponíveis.  
**Completar a missão** — o animal realiza sua tarefa.  
**Receber a ficha** — é exibida a ficha do animal, com a fonte.  
**Próxima fase** — o próximo desafio começa; depois da última fase, abre a tela final.

---

## 8. PROGRESSÃO

O jogo possui progressão linear entre duas fases.

| Habitat | Fase | Conteúdos |
|---|---|---|
| Floresta | Fase 1 — A Ponte da Tartaruga | comprimento (metros); soma de medidas |
| Montanhas | Fase 2 — A Gangorra da Cabra | massa (gramas e quilogramas); equilíbrio; conversão 1 kg = 1000 g |

### Progressão de dificuldade

| | Fase 1 — Ponte | Fase 2 — Gangorra |
|---|---|---|
| Objetos | 3 troncos (3 m, 3 m, 4 m) | 4 pedras (500 g, 2 kg, 1 kg, 500 g) |
| Operação | somar até um alvo exato (6 m) | somar de um lado e comparar com o outro (diferença de 3 kg) |
| Unidades | uma só (m) | duas (g e kg), com conversão |
| Soluções | uma | duas (2 kg + 1 kg, ou 2 kg + 500 g + 500 g) |
| Totais na tela | sim ("Progresso: X / Y") | não, o jogador soma sozinho |
| Erro | troncos voltam | pedras podem ser trocadas; cair no abismo volta à margem |

---

## 9. PERSONAGENS

### Protagonista

**Nome:** Tommy

**Descrição:** jovem pesquisador apaixonado por animais. Sua missão é viajar por habitats registrando espécies e ajudando os animais em tarefas do cotidiano.

**Habilidades:** caminhar, pular, interagir com objetos, carregar pedras, fotografar animais, consultar o diário.

### Animais

Cada fase possui um animal diferente. Os animais não acompanham o jogador: ficam num ponto específico aguardando ajuda e, depois que o desafio é resolvido, executam uma pequena ação.

| Habitat | Animal | Nome científico |
|---|---|---|
| Floresta | Tartaruga | Ordem Testudines |
| Montanhas | Cabra-montesa | *Capra pyrenaica* |

---

## 10. MUNDO E LEVEL DESIGN

O mundo do jogo é composto por dois habitats, cada um com identidade visual própria e um desafio relacionado às características do ambiente.

```
Habitats
├── Floresta   — Fase 1: A Ponte da Tartaruga
└── Montanhas  — Fase 2: A Gangorra da Cabra
```

### Estrutura de uma fase

```
Quadro de objetivo → Área de exploração → Animal → Puzzle → Área liberada → Ficha
```

### Fase 1 — A Ponte da Tartaruga (Floresta)

- **Cenário:** margem esquerda com três troncos, rio no meio e margem direita com a tartaruga.
- **Missão:** formar uma ponte de 6 m.
- **Objetos:** troncos com o comprimento escrito (3 m, 3 m e 4 m).
- **Regras:** o jogador coleta os troncos (E), vai à margem e constrói a ponte (E). Se o total for 6 m, a ponte aparece e a tartaruga atravessa. Se passar, os troncos voltam para nova tentativa. Se faltar, a HUD diz quanto falta.
- **Aprendizado:** soma de comprimentos em metros; a tartaruga e a ficha da espécie.
- **Papel:** introdução do jogo, dos controles e da lógica de "somar para resolver".

### Fase 2 — A Gangorra da Cabra (Montanhas)

- **Cenário:** a margem do jogador, um abismo e uma plataforma alta onde está a cabra-montesa. A plataforma é mais alta que o pulo, então só se chega a ela pela gangorra.
- **Missão:** levantar a rampa da gangorra até a plataforma.
- **Objetos:** 4 pedras com o peso escrito (500 g, 2 kg, 1 kg e 500 g) e uma gangorra sobre o abismo.
- **Regras:** o jogador carrega pedras (E) e as larga na gangorra. O peso do lado da margem sobe o lado da cabra; peso do lado da cabra desce de volta. Quando a diferença entre os lados chega a **3 kg**, a tábua vira uma rampa até a plataforma. A tábua só inclina, sem mostrar números: é o jogador quem soma.
- **Soluções:** 2 kg + 1 kg, ou 2 kg + 500 g + 500 g.
- **Aprendizado:** massa em gramas e quilogramas; conversão (1 kg = 1000 g); soma e comparação entre dois lados; a cabra-montesa e sua ficha.
- **Papel:** segundo desafio de medidas, com gramas e quilogramas, mantendo a ponte como introdução.

---

## 11. NARRATIVA

### Contexto

O jogador controla Tommy, um jovem explorador que viaja por habitats naturais estudando a fauna local. Durante as expedições, encontra animais que precisam de ajuda para realizar tarefas comuns do dia a dia.

Esses problemas não representam situações de perigo, mas desafios naturais do ambiente, como atravessar um rio ou acessar outra área do habitat.

Ao ajudar os animais, Tommy registra informações sobre cada espécie em seu diário, ampliando seu conhecimento sobre a biodiversidade.

### Introdução

Ao iniciar o jogo, Tommy recebe a missão de percorrer habitats para completar seu diário de animais. Cada fase começa com um quadro que apresenta o animal e o desafio. As duas fases são jogadas em sequência.

### Desenvolvimento

Durante a exploração, o jogador encontra um animal e observa o desafio que precisa ser resolvido. Após solucionar o problema utilizando os objetos do cenário, o animal completa sua atividade. Como recompensa, o jogador registra a espécie no diário e segue a jornada.

### Final

Depois da Fase 2 aparece a tela **Expedição concluída!**, com os animais ajudados.

---

## 12. INTERFACE (UI)

A interface é simples e ocupa pouco espaço na tela para não interferir na exploração do cenário.

### HUD

- **Objetivo** no canto superior esquerdo, que muda conforme a situação.
- **Progresso** ("Progresso: 3 m / 6 m"), só na Fase 1.
- **Mensagem de feedback** no alto da tela, por poucos segundos.
- **Ícones da câmera (F) e do diário (J)** no lado direito, acesos quando em uso.
- **Avisos junto aos objetos** (por exemplo, "Construir ponte (E)" e "Fotografar (F)").
- **Esc** abre a pausa.

```
┌────────────────────────────────────────────────────────┐
│ Objetivo: Ajude a tartaruga ...                  ┌───┐ │
│ Progresso: 3 m / 6 m                             │ F │ │  câmera
│                                                  ├───┤ │
│           mensagem de feedback                   │ J │ │  diário
│                                                  └───┘ │
│                         CENÁRIO                        │
│                                                        │
└────────────────────────────────────────────────────────┘
```

### Tela inicial

O jogo abre em uma tela com cenário (céu, montanhas, chão, Tommy, a tartaruga e a cabra), o título e quatro botões:

- **Jogar:** começa uma expedição nova na Fase 1.
- **Como jogar:** explica o jogo e lista as teclas.
- **Diário do explorador:** abre o diário.
- **Sair.**

```
##########################################
        ANIMAL RESCUE EXPEDITION
   Ajude os animais e descubra como eles vivem

              [ JOGAR ]
            [ COMO JOGAR ]
       [ DIÁRIO DO EXPLORADOR ]
               [ SAIR ]
##########################################
```

### Quadro de objetivo

Ao entrar na fase, um quadro explica o objetivo, as unidades e as teclas. O jogo só começa depois que o jogador confirma (botão ou tecla E).

### Menu de pausa

Título "Jogo pausado", lista de teclas e três botões: Continuar, Recomeçar a fase, Menu inicial.

### Diário do explorador

Caderno de duas páginas. A esquerda traz o índice das espécies com a situação de cada uma; a direita traz a foto, o nome e, para espécies ajudadas, a ficha completa com a fonte.

### Tela de curiosidade (ficha do animal)

Exibida ao concluir a missão. Informações: imagem, nome, nome científico, habitat, alimentação, curiosidade e fonte. Botões: Jogar de novo e Próxima fase (ou Concluir expedição).

### Tela final

Mostra "Expedição concluída!", uma ficha pequena de cada animal com a situação (Ajudada) e um resumo do que foi usado (comprimentos em metros e pesos em gramas e quilos). Botões: Jogar de novo, Diário do explorador, Menu inicial e Sair.

---

## 13. DIREÇÃO DE ARTE

### Estilo visual

O jogo utiliza gráficos 2D em estilo cartoon, com proporções simplificadas e cores vibrantes. Os animais (tartaruga e cabra-montesa) são desenhados no mesmo estilo para formar um conjunto coerente.

### Paleta de cores

| Habitat | Cores predominantes |
|---|---|
| Floresta | Verde e marrom |
| Montanhas | Cinza, azul-acinzentado e branco, com terra e grama |

### Cenários

Os cenários são compostos por árvores, rios, pedras, vegetação e montanhas. Os elementos visuais também auxiliam o jogador a identificar quais objetos fazem parte do puzzle — por exemplo, o peso escrito nas pedras e o tamanho e a cor delas, que aumentam com o peso.

### Personagens

Tommy utiliza roupas de explorador. Os animais são inspirados em espécies reais.

### Moodboard

Referências visuais:

- *A Short Hike* (paleta de cores e exploração)
- *Alba: A Wildlife Adventure* (temática ambiental)
- *Spirit of the North* (natureza)
- *Animal Crossing* (simplicidade visual)

---

## 14. ANIMAÇÕES

### Protagonista

| Nome | Descrição |
|---|---|
| Idle | Personagem parado |
| Run | Correndo |
| Jump | Pulando |

### Animais

| Nome | Descrição |
|---|---|
| Idle | Animal parado (imagem fixa) |
| Ação de missão | A tartaruga atravessa a ponte com balanço; a cabra desce da plataforma e some |

---

## 15. INTELIGÊNCIA ARTIFICIAL

Os animais possuem comportamento simples. Permanecem aguardando até que o desafio seja resolvido e depois executam a ação correspondente.

```
Aguardando ── puzzle resolvido ──▶ Executando tarefa ──▶ Missão finalizada
```

A tartaruga fica parada até a ponte aparecer, atravessa até a outra margem e libera a ficha. A cabra fica na plataforma até o jogador chegar a ela e apertar E; então desce e some.

---

## 16. GAMEPLAY EXAMPLE

### Floresta — Tartaruga

Ao entrar na fase, o jogador encontra uma tartaruga do outro lado do rio. Durante a exploração, observa troncos com comprimentos escritos (3 m, 3 m e 4 m). A ponte precisa somar exatamente 6 m. Quando o total está correto e a ponte é construída, a tartaruga atravessa. Depois da travessia, a ficha completa é exibida, com os botões Jogar de novo e Próxima fase.

### Montanhas — Cabra-montesa

Ao entrar na fase, o jogador vê a cabra numa plataforma alta, do outro lado de um abismo. Na margem há quatro pedras com os pesos escritos: 500 g, 2 kg, 1 kg e 500 g. Ele observa que a gangorra inclina com o peso. Carrega a pedra de 2 kg até a tábua e vê o lado da cabra subir. Soma mentalmente (2 kg + 1 kg = 3 kg), larga a de 1 kg e a tábua vira uma rampa. Sobe a rampa, aperta E perto da cabra e ela desce da plataforma. Aparece a ficha da cabra-montesa.

---

## 17. TEMA SÉRIO

O tema sério do jogo é a **fauna e a biodiversidade**: o jogador conhece animais reais, seus habitats e hábitos e confere as fontes das informações. Grandezas e Medidas entram como mecânica de apoio nas fases.

Conteúdos de medidas trabalhados:

- medidas de comprimento (m);
- medidas de massa (g e kg);
- soma e comparação de grandezas;
- conversão de unidades (1 kg = 1000 g).

---

## 18. ANÁLISE COMPARATIVA

Foram escolhidos dois jogos que se parecem com *Animal Rescue Expedition* em pontos diferentes: um pela temática de fauna, câmera e diário; outro pela forma de ensinar por tentativa e aumentar a dificuldade.

| | *Alba: A Wildlife Adventure* | *Zoombinis* | *Animal Rescue Expedition* |
|---|---|---|---|
| Tipo | exploração relaxante com tema ambiental | quebra-cabeças de lógica, educacional | puzzle-adventure 2D educativo |
| Foco | conservação da fauna; fotografar e catalogar animais | pensamento lógico e matemático (12 puzzles) | fauna, com medidas como mecânica |
| Como ensina | diário de campo com nome comum, nome científico, tipo de área e foto de cada animal | sem instruções: o jogador testa hipóteses e aprende com as tentativas erradas | o desafio exige somar medidas; a ficha só completa depois de ajudar o animal |
| Dicas | guia do jogo e aviso "Unidentified" quando a câmera aponta para um animal ainda não identificado | nenhuma explícita; um guia separado dá pistas | quadro de objetivo, objetivo na HUD que muda, mensagens e a inclinação da gangorra |
| Dificuldade | quase não há; não existe estado de derrota e o jogador escolhe o ritmo | sobe automaticamente depois de cada três puzzles resolvidos, em quatro níveis | sobe de uma fase para a outra |
| Erro | sem derrota | falhas fazem parte da descoberta; dá para recuperar o que perdeu | sem derrota: os troncos voltam e o jogador reaparece na margem |
| Coleção | 62 animais em 8 áreas | — | diário com estados: não vista, observada e ajudada |

### O que a comparação sugere para o jogo

- **Dicas (a partir de *Alba*):** o aviso na câmera ("Fotografar (F)") faz papel parecido com o do "Unidentified". As dicas ficam perto do objeto e na HUD, em frases curtas, sem bloquear o jogo. O jogo não tem tela de derrota.
- **Erro como informação (a partir de *Zoombinis*):** a inclinação da gangorra mostra se a tentativa está perto ou longe da solução. Por isso a Fase 2 não mostra os totais.
- **Coleção (a partir de *Alba*):** o diário com a situação de cada espécie funciona como motivo para voltar a jogar.

---

## 19. TESTE COM JOGADOR DE PRIMEIRA VIAGEM

Roteiro preparado para observar onde colocar as dicas e como a dificuldade se comporta, com alguém que nunca jogou.

### Participantes

- 1 a 3 pessoas que nunca jogaram o jogo, de preferência de 12 a 16 anos (ou de perfil parecido).
- Quem aplica o teste não explica o jogo e não ajuda, a menos que a pessoa fique parada por mais de 2 minutos.

### Como aplicar

1. Explicar só: "Vamos testar o jogo, não você. Pode falar em voz alta o que está pensando."
2. Abrir o jogo na tela inicial e deixar a pessoa jogar as duas fases, sem instruções.
3. Anotar o que acontece sem comentar.
4. Ao final, fazer as perguntas abaixo.

### Perguntas depois do teste

1. Você entendeu o que precisava fazer em cada fase? O que ficou confuso?
2. Você leu o quadro do início? Ele ajudou?
3. Houve algum momento em que você não sabia o que fazer? Qual?
4. De 1 (muito fácil) a 5 (muito difícil), como foi cada fase?
5. Você entendeu as unidades (m, g e kg)?
6. Faltou alguma dica? Alguma dica atrapalhou?
7. Você usou a câmera (F) e o diário (J)? Por quê?
8. O que aprendeu sobre a tartaruga e a cabra-montesa?

### O que observar

**Fase 1 — Ponte da Tartaruga:** tempo até concluir; vezes que passou de 6 m; vezes que validou com menos de 6 m; se leu o quadro de objetivo; momentos em que ficou parado; se pediu ajuda.

**Fase 2 — Gangorra da Cabra:** tempo até concluir; pedras largadas antes de acertar; quedas no abismo; se entendeu que kg é maior que g; se somou antes de largar ou foi por tentativa; momentos em que ficou parado; se pediu ajuda.

**Geral:** uso da câmera e do diário; se achou a tela inicial e o botão Jogar; nota de dificuldade de cada fase (1 a 5).

---

## APÊNDICE — Fontes

### Fichas dos animais

As fontes abaixo são as mesmas citadas no campo "Fonte" de cada ficha dentro do jogo.

- *Tartaruga:* Mitchell e Buhlmann, Virginia Tech (publicação 420-529); Zoológico de San Diego (Animals & Plants).
- *Cabra-montesa:* Lista Vermelha da IUCN (*Capra pyrenaica*, Herrero et al., 2024); Galemys, v. 39 (dieta no Parque Nacional da Peneda-Gerês).

### Análise comparativa

- GAME INFORMER. *Alba: A Wildlife Adventure Review*. Disponível em: <https://gameinformer.com/review/alba-a-wildlife-adventure/alba-a-wildlife-adventure-review-a-good-deed>.
- KEENGAMER. *Alba: A Wildlife Adventure: Beginner's Guide*. Disponível em: <https://www.keengamer.com/articles/guides/alba-a-wildlife-adventure-beginners-guide/>.
- TERC. *Zoombinis: Detailed Guide*. Disponível em: <https://www.terc.edu/zoombinis/wp-content/uploads/sites/16/2021/01/ZoombinisDetailedGuide.pdf>.
- TERC. *Zoombinis: Educational Benefits & Puzzle-Solving Strategies*. Disponível em: <https://www.terc.edu/edge/wp-content/uploads/sites/30/2021/03/mathlearning-1.pdf>.
