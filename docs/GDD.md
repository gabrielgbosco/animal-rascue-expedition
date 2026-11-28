# GAME DESIGN DOCUMENT (GDD)

# Animal Rescue Expedition

**Curso:** Engenharia de Software
**Disciplina:** Projeto de Aprendizagem Colaborativa Extensionista III
**Turma:** T2ESOFT03NA
**Integrante:** Gabriel Grabowski Bosco
**Versão do documento:** 1.1 (novembro/2026)

---

## Histórico de versões

| Versão | Data | Mudanças |
|---|---|---|
| 1.0 | — | GDD inicial: conceito, pilares, mecânicas, sistemas, quatro habitats planejados. |
| 1.1 | novembro/2026 | Ajustes pedidos no feedback da professora, ajuste do foco do projeto (a matemática deixa de ser obrigatória), descrição do que foi entregue na primeira versão jogável (duas fases), análise comparativa e roteiro de teste com jogador de primeira viagem. |

## Ajustes pedidos pela professora (versão 1.1)

Este quadro liga cada ponto do feedback ao que mudou no jogo e ao lugar do GDD onde está descrito.

| Pedido da professora | O que foi feito | Seção |
|---|---|---|
| A missão deve estar acessível ao abrir o jogo (antes aparecia só o personagem em uma plataforma e era preciso abrir a cena da floresta). | O jogo abre em uma **tela inicial**. O botão **Jogar** leva direto à Fase 1, que começa com um quadro explicando o objetivo. | 12 |
| Ajustar as mensagens: com 7 m o jogo ainda orientava a construir a ponte. | A HUD agora guia conforme o total coletado. Só manda construir com exatamente 6 m. Passando de 6 m, avisa quanto o jogador tem e explica que os troncos voltam para uma nova tentativa. | 5.7 e 12 |
| Depois da travessia, mostrar a ficha da tartaruga e ter um botão para jogar de novo. | Ao terminar a travessia aparece a **ficha da espécie** (nome, nome científico, habitat, alimentação, curiosidade e fonte) com os botões **Jogar de novo** e **Próxima fase**. | 5.5 e 12 |
| Manter a ponte como introdução e acrescentar um desafio com metros e centímetros. | A ponte continua como **Fase 1**. O desafio de medidas foi adaptado para **gramas e quilogramas** (em vez de metros e centímetros) e virou a **Fase 2**, a Gangorra da Cabra. | 10 e 18 |
| Fazer uma comparação curta com dois jogos parecidos. | Comparação com *Alba: A Wildlife Adventure* e *Zoombinis*. | 19 |
| Fazer um teste com alguém jogando pela primeira vez, para decidir onde colocar as dicas e como aumentar a dificuldade. | Roteiro de teste pronto, com tabelas de registro. **Os resultados ainda precisam ser coletados** e preenchidos. | 20 |

**Ajuste de foco do projeto.** Segundo a professora, a parte de matemática não é mais obrigatória. O que o projeto mantém é a ideia central: um explorador que ajuda animais em apuros e o jogador que aprende sobre a fauna. Grandezas e Medidas continuam presentes como **mecânica de jogo** nas duas fases entregues, mas deixam de ser o objetivo principal do projeto. O tema sério passa a ser a **fauna e a biodiversidade**.

---

## 1. HIGH CONCEPT

### Resumo do Jogo

*Animal Rescue Expedition* é um jogo sério do gênero Puzzle Adventure 2D, desenvolvido para estudantes de 12 a 16 anos. O jogador assume o papel de um jovem explorador que viaja por diferentes habitats naturais para ajudar animais a superar desafios do cotidiano. Cada fase apresenta um problema diferente, cuja solução depende da interação com o ambiente. Nas fases da primeira versão, a solução usa medidas de comprimento (metros) e de massa (gramas e quilogramas).

Ao concluir cada missão, o jogador desbloqueia a ficha do animal ajudado, com informações reais obtidas em fontes científicas. Assim, o jogo incentiva o aprendizado sobre biodiversidade e preservação da fauna.

O aprendizado acontece de forma integrada à jogabilidade, sem interromper a experiência com perguntas ou exercícios tradicionais.

### Diferencial Principal

O principal diferencial é a combinação de **aventura de campo com ciência**: o jogador fotografa os animais com a câmera, registra as espécies no diário do explorador e só completa a ficha de cada animal depois de ajudá-lo. Os conceitos de medidas são usados como parte da resolução dos quebra-cabeças, e não como questionário ou múltipla escolha.

### Experiência Principal

A experiência do jogador é baseada em exploração, observação e resolução de problemas.

Cada fase ocorre em um habitat natural diferente. Ao iniciar uma missão, o jogador encontra um animal que precisa de ajuda. Para solucionar o problema, é necessário explorar o cenário, carregar objetos, construir caminhos e equilibrar pesos. Os desafios aumentam gradualmente de complexidade.

Ao finalizar cada missão, a ficha do animal é completada no diário e a próxima fase é liberada.

### Público-Alvo

Estudantes entre 12 e 16 anos, correspondentes aos anos finais do Ensino Fundamental. O jogo também pode ser usado como ferramenta complementar por professores em atividades de sala de aula ou laboratório de informática.

O jogo foi pensado para jogadores casuais: controles simples, interface intuitiva e mecânicas fáceis de entender.

---

## 2. VISÃO GERAL DO PROJETO

**Gênero:** Puzzle Adventure 2D. Combina exploração de cenários com quebra-cabeças baseados em interação com objetos do ambiente.

**Subgêneros:** Serious Game, Educacional, Puzzle, Exploração.

Embora tenha finalidade educativa, o projeto prioriza o entretenimento: o conteúdo é aprendido durante a jogabilidade.

**Plataforma:** PC (Windows), com teclado. Os botões dos menus também respondem ao mouse.

**Engine:** Godot 4.6 (GDScript).

**Classificação indicativa:** Livre. O jogo não tem violência, linguagem imprópria, conteúdo sexual ou qualquer elemento inadequado para menores.

**Monetização:** nenhuma. O projeto tem finalidade exclusivamente acadêmica e educacional, sem compras internas, anúncios ou conteúdo pago.

**Número de jogadores:** single player.

### Status do projeto

O projeto foi desenvolvido como atividade da disciplina. Até a versão 1.1 foram entregues:

- este GDD;
- protótipo funcional em Godot;
- **primeira versão jogável com duas fases**: Floresta (Ponte da Tartaruga) e Montanhas (Gangorra da Cabra), tela inicial, menu de pausa e tela final;
- câmera e diário do explorador;
- 58 testes automatizados (regras, fluxo das fases, diário e telas).

Ficam para versões futuras: os habitats Oceano e Savana, novas espécies, mapa de seleção de habitats, música e efeitos sonoros e ampliação das fichas. O estado de cada item está no Apêndice A.

---

## 3. PILARES DE DESIGN

Os pilares orientam todas as decisões de desenvolvimento. Toda mecânica, fase, interface ou elemento visual deve fortalecer esses pilares.

### Pilar 1 — Exploração e Descoberta

Cada fase é um habitat diferente, com novos ambientes e espécies. O jogador não recebe a solução pronta: observa o cenário, identifica os elementos disponíveis e entende como o ambiente funciona. Influencia a organização das fases, a disposição dos objetos, a descoberta dos animais e o desbloqueio das fichas.

Exemplos: explorar a floresta até encontrar uma tartaruga; observar o rio antes de construir uma ponte; descobrir como alcançar uma plataforma alta.

### Pilar 2 — Aprendizagem Integrada

O aprendizado acontece naturalmente durante a resolução dos desafios. O jogo nunca mostra uma tela perguntando qual é a resposta correta. *(v1.1: o conteúdo de medidas é uma mecânica das fases, e o aprendizado sobre os animais acontece pela câmera, pelo diário e pelas fichas.)*

Exemplos: somar o comprimento dos troncos para fechar a ponte; somar os pesos das pedras para levantar a rampa da cabra.

### Pilar 3 — Resolução de Problemas

Cada fase apresenta um problema diferente, com um conjunto de elementos para observar antes da solução. O jogador interpreta o ambiente e experimenta possibilidades. Influencia o level design, a organização dos puzzles e a progressão de dificuldade.

### Pilar 4 — Curiosidade Científica

Cada animal tem uma ficha com informações reais, obtidas em fontes científicas e **citadas na própria ficha**. A ficha completa só é liberada depois que a missão é concluída; antes disso o diário mostra apenas o que o jogador viu. Isso incentiva a completar a coleção de espécies.

### Pilar 5 — Simplicidade e Acessibilidade

As mecânicas são fáceis de aprender, os controles são poucos e a interface mostra pouca informação ao mesmo tempo. Esse pilar influencia a interface, a HUD, os controles, os tutoriais e a organização visual.

---

## 4. CORE GAMEPLAY

### O que o jogador faz

O jogador controla um explorador que viaja por habitats naturais para ajudar animais. Em cada fase há um animal diferente e um desafio ligado ao ambiente onde ele vive. Para resolvê-lo, o jogador explora o cenário, interage com objetos e aplica conceitos de medidas. Ao concluir, a ficha do animal é completada e a próxima fase é liberada.

### Como joga (fluxo da primeira versão)

1. O jogador abre o jogo e vê a **tela inicial**.
2. Aperta **Jogar** e a Fase 1 é carregada.
3. Um quadro apresenta o objetivo da fase.
4. O jogador explora o cenário e encontra o animal.
5. Interage com os objetos do ambiente.
6. Resolve o puzzle com as mecânicas da fase.
7. O animal completa sua tarefa.
8. A **ficha do animal** é exibida e registrada no diário.
9. O jogador escolhe **Jogar de novo** ou **Próxima fase**.
10. Após a última fase, a **tela final** mostra os animais ajudados.

### Objetivo principal

Completar os desafios de cada habitat ajudando os animais e ampliando o diário de espécies.

### Fluxograma do gameplay principal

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

### Exemplo de gameplay

**Habitat:** Floresta. **Animal:** Tartaruga. **Missão:** atravessar um rio.

O jogador encontra troncos espalhados pelo cenário, cada um com um comprimento escrito (3 m, 3 m e 4 m). O rio exige uma ponte de exatamente 6 m. O jogador coleta os troncos certos e vai até a margem para construir a ponte. Quando o total é 6 m, a ponte aparece, a tartaruga atravessa, a missão termina e a ficha da espécie é mostrada.

---

## 5. MECÂNICAS

### 5.1 Movimentação

**Objetivo:** permitir que o jogador explore os habitats.

O jogo é de plataforma 2D. **A** e **D** (ou as setas) movem o personagem para os lados; **Espaço**, **W** ou a seta para cima fazem o personagem pular. Ao soltar as teclas, o personagem volta à animação parada (Idle). *(v1.1: a versão 1.0 previa W, A, S e D, mas as fases são de plataforma e não precisam do movimento vertical.)*

### 5.2 Interação com objetos

**Objetivo:** permitir o uso dos objetos necessários para resolver os desafios.

1. O jogador se aproxima de um objeto interativo e aparece um aviso com a tecla.
2. Aperta **E**.
3. A ação correspondente é executada.

Exemplos: coletar um tronco, construir a ponte, pegar uma pedra, largar uma pedra, ajudar o animal.

**Carregar pedras (Fase 2).** Com uma pedra nas mãos, o jogador anda mais devagar (70% da velocidade) e a tecla **E** passa a largar a pedra. Só dá para largar com os pés no chão. Largada sobre a gangorra, a pedra fica na tábua; em outro lugar, fica no chão.

### 5.3 Resolução de puzzles

1. O jogador observa o problema.
2. Explora o cenário e identifica os objetos disponíveis.
3. Usa os objetos e soma os valores.
4. Quando as condições são atendidas, o puzzle é concluído.

Erros não são punidos com tela de derrota. Na Fase 1, passar do comprimento devolve os troncos para nova tentativa. Na Fase 2, cair no abismo faz o explorador voltar à margem (e a pedra que ele carregava volta ao lugar de origem).

### 5.4 Ajuda ao animal

1. O puzzle é resolvido e o caminho do animal é liberado.
2. O animal executa sua ação: a tartaruga atravessa a ponte; a cabra, ao ser ajudada, desce da plataforma e vai embora.
3. A missão é considerada concluída.

### 5.5 Sistema de curiosidades (ficha do animal)

Ao concluir a missão, uma tela mostra a ficha do animal: imagem, nome popular, nome científico, habitat, alimentação, curiosidade e **fonte da informação**. A ficha tem dois botões: **Jogar de novo** (recarrega a fase) e **Próxima fase** (ou **Concluir expedição**, na última fase). O animal é registrado como *ajudado* no diário.

### 5.6 Câmera e diário do explorador

A tecla **F** fotografa o animal que estiver na tela. Quando há um animal visível, aparece sobre ele o aviso "Fotografar (F)"; sem animal na tela, o jogo avisa que não há nada para fotografar. A tecla **J** abre o diário, um caderno de duas páginas (A/D ou setas viram a página; J ou Esc fecham).

Cada espécie tem um dos três estados:

| Estado | Como se chega | O que o diário mostra |
|---|---|---|
| Não vista | ainda não encontrada | nome escondido ("???") e foto em silhueta |
| Observada | o jogador a fotografou | nome e foto; uma dica diz que é preciso ajudar o animal para completar a ficha |
| Ajudada | a missão foi concluída | ficha completa, com a fonte |

### 5.7 Mensagens e dicas (HUD)

*(Novo na v1.1, atendendo ao feedback.)* A HUD mostra o **objetivo atual**, que muda conforme a situação do jogador, e mensagens curtas de feedback. Exemplos da Fase 1: "Muito bem! Agora vá até a margem do rio e construa a ponte" só aparece com exatamente 6 m; com mais de 6 m aparece "Passou de 6 m (você tem 7 m). Vá até a margem e aperte E para devolver os troncos e tentar de novo". Na Fase 2, a HUD informa se o lado da cabra está subindo ou descendo e avisa quando a rampa chegou à plataforma. A Fase 2 não mostra os totais de peso: o jogador precisa somar sozinho.

### 5.8 Pausa

A tecla **Esc** abre o menu de pausa, com os controles e as opções **Continuar**, **Recomeçar a fase** e **Menu inicial**. A pausa não abre sobre a introdução, a ficha ou o diário.

### 5.9 Progressão entre fases

1. A missão é concluída e a ficha é mostrada.
2. O jogador escolhe a próxima fase ou, depois da última, a tela final.

---

## 6. SISTEMAS

### 6.1 Sistema de missões

Cada fase tem uma missão principal, iniciada ao entrar na fase (depois do quadro de objetivo). Ao cumprir as condições do desafio, a missão é concluída.

```
Entrar na fase → Ler o objetivo → Resolver o desafio → Missão concluída → Ficha do animal
```

### 6.2 Sistema de progressão

A progressão é linear: Fase 1 (Floresta) → Fase 2 (Montanhas) → tela final. A estrutura completa planejada por habitat continua a mesma da versão 1.0 e está na seção 10.

### 6.3 Sistema de curiosidades (fichas)

Cada ficha contém: nome popular, nome científico, habitat, alimentação, curiosidade e **fonte**. O jogador consulta as fichas no diário (tecla J, ou botão da tela inicial e da tela final).

### 6.4 Sistema de interação

Objetos interativos têm uma área de colisão. Quando o jogador entra nela, o objeto é destacado (e, quando existe, aparece a tecla). Ao apertar E, a ação é executada.

### 6.5 Sistema de salvamento

O diário é salvo automaticamente a cada mudança (arquivo `journal.json` na pasta de dados do jogo). Cada nova expedição, iniciada pelo botão **Jogar**, começa com o diário em branco. O progresso entre fases não é salvo: a versão atual é curta e as fases são jogadas em sequência. *(v1.1: a versão 1.0 previa salvar fases concluídas e habitats desbloqueados, o que só faz sentido com o mapa de habitats.)*

### 6.6 Fluxo entre telas

*(Novo na v1.1.)* Um gerenciador central define a ordem das telas e faz a troca com um fade rápido: **Tela inicial → Fase 1 → Fase 2 → Tela final**. A tela final leva de volta ao início ou a uma nova expedição.

---

## 7. CORE GAME LOOP

```
Explorar → Encontrar um animal → Resolver o desafio → Completar a missão
    ↑                                                         │
    └──────── Próxima fase ← Receber a ficha do animal ←──────┘
```

- **Explorar:** o jogador percorre o habitat observando o ambiente.
- **Encontrar um animal:** cada fase tem um animal que precisa de ajuda (e que pode ser fotografado).
- **Resolver o desafio:** o jogador usa os objetos disponíveis.
- **Completar a missão:** o animal realiza sua tarefa.
- **Receber a ficha:** é exibida a ficha do animal, com a fonte.
- **Próxima fase:** o próximo desafio começa.

---

## 8. PROGRESSÃO

A progressão é linear. Cada habitat traz um grupo de conteúdos de medidas, do mais simples ao mais combinado.

| Habitat | Situação | Conteúdos |
|---|---|---|
| 1 — Floresta | **Entregue (Fase 1)** | comprimento (metros); soma de medidas |
| 2 — Montanhas | **Entregue (Fase 2)** | massa (gramas e quilogramas); equilíbrio; conversão 1 kg = 1000 g |
| 3 — Oceano | Planejado | capacidade; volume; comparação de quantidades |
| 4 — Savana | Planejado | combina os conceitos anteriores |

*(v1.1: na versão 1.0 as Montanhas eram o terceiro habitat; foram antecipadas para a segunda fase para acrescentar o desafio de medidas pedido pela professora. O Oceano passa a ser o terceiro.)*

### Progressão de dificuldade dentro da versão entregue

| | Fase 1 — Ponte | Fase 2 — Gangorra |
|---|---|---|
| Objetos | 3 troncos (3 m, 3 m, 4 m) | 4 pedras (500 g, 2 kg, 1 kg, 500 g) |
| Operação | somar até um alvo exato (6 m) | somar de um lado e comparar com o outro (diferença de 3 kg) |
| Unidades | uma só (m) | duas (g e kg), com conversão |
| Soluções | uma | duas (2 kg + 1 kg, ou 2 kg + 500 g + 500 g) |
| Totais na tela | sim ("Progresso: X / Y") | não, o jogador soma sozinho |
| Erro | troncos voltam | pedras podem ser trocadas; cair no abismo volta à margem |

Os ajustes de dificuldade já previstos para as próximas versões estão na seção 20.4.

---

## 9. PERSONAGENS

### Protagonista

**Nome:** Explorador (nome provisório). Jovem pesquisador apaixonado por animais. Sua missão é viajar por habitats registrando espécies e ajudando animais em tarefas do cotidiano.

**Habilidades:** caminhar, pular, interagir com objetos, carregar pedras, fotografar animais, consultar o diário.

### Animais

Cada fase tem um animal diferente. Os animais não acompanham o jogador: ficam num ponto específico aguardando ajuda e, depois que o desafio é resolvido, executam uma pequena ação.

| Habitat | Animal | Nome científico | Situação |
|---|---|---|---|
| Floresta | Tartaruga | Ordem Testudines | **Entregue** |
| Montanhas | Cabra-montesa | *Capra pyrenaica* | **Entregue** |
| Oceano | Golfinho | Família Delphinidae | Planejado |
| Savana | Elefante | *Loxodonta africana* | Planejado |

---

## 10. MUNDO E LEVEL DESIGN

O mundo é dividido em habitats naturais, cada um com identidade visual e desafios próprios.

```
Habitats
├── Floresta   (Fase 1 entregue; fases 2 e 3 planejadas)
├── Montanhas  (Fase 1 entregue; fase 2 planejada)
├── Oceano     (planejado)
└── Savana     (planejado)
```

### Estrutura de uma fase

```
Quadro de objetivo → Área de exploração → Animal → Puzzle → Área liberada → Ficha
```

### Fase 1 — A Ponte da Tartaruga (Floresta)

- **Cenário:** margem esquerda com três troncos, rio no meio e margem direita com a tartaruga.
- **Missão:** formar uma ponte de 6 m.
- **Objetos:** troncos com o comprimento escrito.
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
- **Papel:** é o **desafio de medidas pedido pela professora**, adaptado de metros e centímetros para gramas e quilogramas, mantendo a ponte como introdução.

---

## 11. NARRATIVA

### Contexto

O jogador controla um jovem explorador que viaja por habitats naturais estudando a fauna local. Durante as expedições, encontra animais que precisam de ajuda para realizar tarefas comuns do dia a dia. Esses problemas não são situações de perigo, mas desafios naturais do ambiente, como atravessar um rio ou alcançar outra área do habitat.

### Introdução

Ao iniciar o jogo, o explorador recebe a missão de percorrer habitats para completar seu diário de animais. Cada fase começa com um quadro que apresenta o animal e o desafio.

### Desenvolvimento

O jogador encontra um animal, observa o desafio e o resolve com os objetos do cenário. O animal completa sua atividade e, como recompensa, o explorador completa a ficha da espécie.

### Final

Na versão entregue, depois da Fase 2 aparece a tela **Expedição concluída!**, com os animais ajudados. Em versões futuras, após todos os habitats, o diário estará completo e o jogador poderá revisitar qualquer fase.

---

## 12. INTERFACE (UI)

A interface é simples e ocupa pouco espaço, para não atrapalhar a exploração.

### 12.1 HUD (gameplay)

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

### 12.2 Tela inicial

Resolve o ponto levantado pela professora: o jogo abre direto em uma tela com cenário (céu, montanhas, chão, o explorador, a tartaruga e a cabra), o título e quatro botões:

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

*(v1.1: a versão 1.0 previa também "Configurações", que fica para uma versão futura, e a seleção de habitat, que não é necessária enquanto há só duas fases em sequência.)*

### 12.3 Quadro de objetivo

Ao entrar na fase, um quadro explica o objetivo, as unidades e as teclas. O jogo só começa depois que o jogador confirma (botão ou tecla E).

### 12.4 Menu de pausa

Título "Jogo pausado", lista de teclas e três botões: Continuar, Recomeçar a fase, Menu inicial.

### 12.5 Diário do explorador

Caderno de duas páginas. A esquerda traz o índice das espécies com a situação de cada uma; a direita traz a foto, o nome e, para espécies ajudadas, a ficha completa com a fonte.

### 12.6 Tela de curiosidade (ficha do animal)

Exibida ao concluir a missão. Informações: imagem, nome, nome científico, habitat, alimentação, curiosidade e fonte. Botões: Jogar de novo e Próxima fase (ou Concluir expedição).

### 12.7 Tela final

*(Novo na v1.1.)* Mostra "Expedição concluída!", uma ficha pequena de cada animal com a situação (Ajudada) e um resumo do que foi usado (comprimentos em metros e pesos em gramas e quilos). Botões: Jogar de novo, Diário do explorador, Menu inicial e Sair.

---

## 13. DIREÇÃO DE ARTE

### Estilo visual

Gráficos 2D em estilo cartoon, com proporções simplificadas e cores vibrantes. Os animais são desenhados no mesmo estilo (a tartaruga e a cabra-montesa) para formar um conjunto coerente.

### Paleta

| Habitat | Cores predominantes |
|---|---|
| Floresta | verde e marrom |
| Oceano | azul e turquesa |
| Montanhas | cinza, azul-acinzentado e branco, com terra e grama |
| Savana | amarelo e laranja |

### Cenários

Árvores, rios, pedras, vegetação, montanhas, areia e água. Os elementos visuais também ajudam o jogador a identificar o que faz parte do puzzle (por exemplo, o peso escrito nas pedras e o tamanho e a cor delas, que aumentam com o peso).

### Personagens

O protagonista usa roupas de explorador. Os animais são inspirados em espécies reais.

### Moodboard (referências)

- *A Short Hike* (paleta e exploração)
- *Alba: A Wildlife Adventure* (temática ambiental)
- *Spirit of the North* (natureza)
- *Animal Crossing* (simplicidade visual)

---

## 14. ANIMAÇÕES

### Protagonista

| Nome | Descrição | Situação |
|---|---|---|
| Idle | Personagem parado | Entregue |
| Run | Correndo | Entregue |
| Jump | Pulando | Entregue |
| Interact | Interagindo com objetos | Planejado |

### Animais

| Nome | Descrição | Situação |
|---|---|---|
| Idle | Animal parado | Entregue (imagem fixa) |
| Happy / Celebrate | Animal realiza a tarefa e comemora | Parcial: a tartaruga atravessa a ponte com balanço; a cabra desce da plataforma e some |

---

## 15. ÁUDIO

Cada habitat terá uma música ambiente (floresta: pássaros, vento, folhas; oceano: ondas e gaivotas; montanhas: vento forte e ambiente calmo; savana: pássaros, insetos e vento).

| Evento | Som |
|---|---|
| Caminhar | Passos |
| Interação | Clique |
| Puzzle resolvido | Som de sucesso |
| Missão concluída | Fanfarra curta |
| Botão | Clique de interface |

**Situação:** o áudio **não foi implementado** na versão 1.1 e está previsto para a próxima versão.

---

## 16. INTELIGÊNCIA ARTIFICIAL

Os animais têm comportamento simples, controlado por uma máquina de estados (FSM). Eles permanecem aguardando até o desafio ser resolvido e depois executam a ação correspondente.

```
Aguardando ── puzzle resolvido ──▶ Executando tarefa ──▶ Missão finalizada
```

Na versão entregue, a tartaruga fica parada até a ponte aparecer, atravessa até a outra margem e libera a ficha. A cabra fica na plataforma até o jogador chegar a ela e apertar E; então desce e some.

---

## 17. GAMEPLAY EXAMPLE

**Habitat:** Montanhas. **Animal:** Cabra-montesa. **Objetivo:** ajudar a cabra a descer da plataforma.

Ao entrar na fase, o jogador vê a cabra numa plataforma alta, do outro lado de um abismo. Na margem há quatro pedras com os pesos escritos: 500 g, 2 kg, 1 kg e 500 g. Ele observa que a gangorra sobre o abismo inclina com o peso. Carrega a pedra de 2 kg até a tábua e vê o lado da cabra subir um pouco. Soma mentalmente (2 kg + 1 kg = 3 kg), larga a de 1 kg e a tábua vira uma rampa. Ele sobe a rampa, aperta E perto da cabra e ela desce da plataforma. Aparece a ficha da cabra-montesa.

*O exemplo da tartaruga (troncos e ponte) está na seção 4.*

---

## 18. TEMA SÉRIO

O tema sério do jogo é a **fauna e a biodiversidade**: o jogador conhece animais reais, seus habitats e hábitos e confere as fontes das informações. Grandezas e Medidas continuam presentes como **mecânica de apoio**, conforme os conteúdos do Ensino Fundamental II, mas não são mais obrigatórias para o conceito do jogo. *(v1.1: ajuste de foco após a orientação da professora.)*

Conteúdos de medidas trabalhados na versão entregue:

- medidas de comprimento (m);
- medidas de massa (g e kg);
- soma e comparação de grandezas;
- conversão de unidades (1 kg = 1000 g).

Conteúdos previstos para versões futuras: capacidade, velocidade, proporcionalidade e conversões com centímetros e metros.

---

## 19. ANÁLISE COMPARATIVA

*(Novo na v1.1, atendendo ao pedido da professora de uma comparação curta com dois jogos parecidos.)*

Foram escolhidos dois jogos que se parecem com *Animal Rescue Expedition* em pontos diferentes: um pela temática de fauna, câmera e diário; outro pela forma de ensinar por tentativa e aumentar a dificuldade.

| | *Alba: A Wildlife Adventure* | *Zoombinis* | *Animal Rescue Expedition* |
|---|---|---|---|
| Tipo | exploração relaxante com tema ambiental | quebra-cabeças de lógica, educacional | puzzle-adventure 2D educativo |
| Foco | conservação da fauna; fotografar e catalogar animais | pensamento lógico e matemático (12 puzzles) | fauna, com medidas como mecânica |
| Como ensina | diário de campo com nome comum, nome científico, tipo de área e foto de cada animal | sem instruções: o jogador testa hipóteses e aprende com as tentativas erradas | o desafio exige somar medidas; a ficha só completa depois de ajudar o animal |
| Dicas | guia do jogo e aviso "Unidentified" quando a câmera aponta para um animal ainda não identificado | nenhuma explícita; um guia separado dá pistas | quadro de objetivo, objetivo na HUD que muda, mensagens e a inclinação da gangorra |
| Dificuldade | quase não há; não existe estado de derrota e o jogador escolhe o ritmo | sobe automaticamente depois de cada três puzzles resolvidos, em quatro níveis | sobe de uma fase para a outra; ainda não varia dentro de uma mesma fase |
| Erro | sem derrota | falhas fazem parte da descoberta; dá para recuperar o que perdeu | sem derrota: os troncos voltam e o jogador reaparece na margem |
| Coleção | 62 animais em 8 áreas | — | diário com estados: não vista, observada e ajudada |

### O que a comparação sugere

- **Dicas (a partir de *Alba*):** o aviso na câmera ("Fotografar (F)") já faz papel parecido com o do "Unidentified". As dicas devem ficar **perto do objeto** e **na HUD**, em frases curtas, e nunca bloquear o jogo. O jogo continua **sem tela de derrota**.
- **Erro como informação (a partir de *Zoombinis*):** não explicar tudo no início. A inclinação da gangorra mostra se a tentativa está perto ou longe da solução, e o jogador aprende com ela. Por isso a Fase 2 não mostra os totais.
- **Dificuldade (a partir de *Zoombinis*):** dar mais de um nível dentro do mesmo desafio, em vez de só criar fases novas. Por exemplo, repetir a gangorra com mais pedras e um alvo maior (seção 20.4).
- **Coleção (a partir de *Alba*):** o diário com a situação de cada espécie já existe e funciona como motivo para voltar a jogar.

---

## 20. TESTE COM JOGADOR DE PRIMEIRA VIAGEM

*(Novo na v1.1.)* A professora pediu um teste com alguém jogando pela primeira vez, para decidir **onde colocar as dicas** e **como aumentar a dificuldade**.

> **Status: o teste ainda não foi aplicado. Esta seção traz o roteiro e as tabelas para registrar os resultados. Os campos "Resultado" precisam ser preenchidos depois da aplicação; nada aqui foi inventado.**

### 20.1 Participantes

- 1 a 3 pessoas que **nunca jogaram** o jogo, de preferência de 12 a 16 anos (ou de perfil parecido).
- Quem aplica o teste não explica o jogo e não ajuda, a menos que a pessoa fique parada por mais de 2 minutos.

### 20.2 Como aplicar

1. Explicar só: "Vamos testar o jogo, não você. Pode falar em voz alta o que está pensando."
2. Abrir o jogo na tela inicial e deixar a pessoa jogar as duas fases, sem instruções.
3. Anotar o que acontece (tabelas abaixo) sem comentar.
4. Ao final, fazer as perguntas da seção 20.3.

### 20.3 Perguntas depois do teste

1. Você entendeu o que precisava fazer em cada fase? O que ficou confuso?
2. Você leu o quadro do início? Ele ajudou?
3. Houve algum momento em que você não sabia o que fazer? Qual?
4. De 1 (muito fácil) a 5 (muito difícil), como foi cada fase?
5. Você entendeu as unidades (m, g e kg)?
6. Faltou alguma dica? Alguma dica atrapalhou?
7. Você usou a câmera (F) e o diário (J)? Por quê?
8. O que aprendeu sobre a tartaruga e a cabra-montesa?

### 20.4 O que observar e registrar

**Fase 1 — Ponte da Tartaruga**

| Medida | Participante 1 | Participante 2 | Participante 3 |
|---|---|---|---|
| Tempo até concluir | | | |
| Vezes que passou de 6 m | | | |
| Vezes que validou com menos de 6 m | | | |
| Leu o quadro de objetivo? | | | |
| Momento em que ficou parado | | | |
| Pediu ajuda? | | | |

**Fase 2 — Gangorra da Cabra**

| Medida | Participante 1 | Participante 2 | Participante 3 |
|---|---|---|---|
| Tempo até concluir | | | |
| Pedras largadas antes de acertar | | | |
| Caiu no abismo? Quantas vezes? | | | |
| Entendeu que "kg" é maior que "g"? | | | |
| Somou antes de largar ou foi por tentativa? | | | |
| Momento em que ficou parado | | | |
| Pediu ajuda? | | | |

**Geral**

| Medida | Participante 1 | Participante 2 | Participante 3 |
|---|---|---|---|
| Usou a câmera (F)? | | | |
| Abriu o diário (J)? | | | |
| Achou a tela inicial e o botão Jogar? | | | |
| Dificuldade da Fase 1 (1 a 5) | | | |
| Dificuldade da Fase 2 (1 a 5) | | | |

### 20.5 Como os resultados vão decidir as mudanças

| Se o teste mostrar... | Então... |
|---|---|
| a pessoa fica parada sem saber o que fazer no começo | colocar a dica **mais perto do objeto** e **mais cedo** (por exemplo, no objetivo da HUD, não só no quadro) |
| a pessoa não lê o quadro de objetivo | encurtar o texto do quadro e passar parte dele para avisos junto aos objetos |
| a fase foi resolvida muito rápido ou só por tentativa | aumentar a dificuldade da forma abaixo |
| a pessoa não entende g e kg | mostrar a regra 1 kg = 1000 g também na HUD |

**Formas de aumentar a dificuldade (previstas, ainda não aplicadas):**

1. **Mais pedras e distratores** (por exemplo, 750 g, 1,5 kg e 250 g), para o jogador escolher com atenção.
2. **Diferença maior entre os lados** (por exemplo, 4 kg ou 4,5 kg), exigindo três ou mais pedras.
3. **Pedras iguais na aparência**, com o peso só na etiqueta (hoje as mais pesadas são maiores e mais escuras).
4. **Mais de um nível por fase** (ideia da comparação com *Zoombinis*).

*A Fase 2 já tem uma medida aplicada de dificuldade: o jogo não mostra os totais de cada lado.*

---

## APÊNDICE A — Estado de implementação (versão 1.1)

| Item | Situação |
|---|---|
| Tela inicial (Jogar, Como jogar, Diário, Sair) | Entregue |
| Fase 1 — Ponte da Tartaruga | Entregue |
| Fase 2 — Gangorra da Cabra | Entregue |
| Quadro de objetivo no início de cada fase | Entregue |
| Mensagens guiadas pela HUD | Entregue |
| Ficha do animal com fonte, "Jogar de novo" e "Próxima fase" | Entregue |
| Câmera (F) e diário (J) | Entregue |
| Menu de pausa (Esc) | Entregue |
| Tela final | Entregue |
| Salvamento automático do diário | Entregue |
| Testes automatizados (58) | Entregue |
| Mapa de seleção de habitats | Planejado |
| Configurações | Planejado |
| Habitats Oceano e Savana (golfinho e elefante) | Planejado |
| Animações Interact e Happy/Celebrate | Planejado |
| Música e efeitos sonoros | Planejado |
| Teste com jogador de primeira viagem | **Pendente** (roteiro na seção 20) |

## APÊNDICE B — Fontes

**Fichas dos animais**

As fontes abaixo são as mesmas citadas no campo "Fonte" de cada ficha dentro do jogo (arquivo `scripts/core/species_db.gd`).

- *Tartaruga:* Mitchell e Buhlmann, Virginia Tech (publicação 420-529); Zoológico de San Diego (Animals & Plants).
- *Cabra-montesa:* Lista Vermelha da IUCN (*Capra pyrenaica*, Herrero et al., 2024); Galemys, v. 39 (dieta no Parque Nacional da Peneda-Gerês).

**Análise comparativa**

- GAME INFORMER. *Alba: A Wildlife Adventure Review*. Disponível em: <https://gameinformer.com/review/alba-a-wildlife-adventure/alba-a-wildlife-adventure-review-a-good-deed>.
- KEENGAMER. *Alba: A Wildlife Adventure: Beginner's Guide*. Disponível em: <https://www.keengamer.com/articles/guides/alba-a-wildlife-adventure-beginners-guide/>.
- TERC. *Zoombinis: Detailed Guide*. Disponível em: <https://www.terc.edu/zoombinis/wp-content/uploads/sites/16/2021/01/ZoombinisDetailedGuide.pdf>.
- TERC. *Zoombinis: Educational Benefits & Puzzle-Solving Strategies*. Disponível em: <https://www.terc.edu/edge/wp-content/uploads/sites/30/2021/03/mathlearning-1.pdf>.

