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
| 1.0 | — | GDD inicial entregue (PDF de 32 páginas): conceito, pilares, mecânicas, sistemas e quatro habitats planejados. |
| 1.1 | novembro/2026 | Atualização a partir do GDD 1.0, com os ajustes pedidos no feedback da professora, o novo foco do projeto (a matemática deixa de ser obrigatória), a descrição do que foi entregue na primeira versão jogável e duas seções novas: análise comparativa e roteiro de teste com jogador de primeira viagem. |

**Como ler esta versão.** O texto abaixo preserva o conteúdo do GDD 1.0. Quando algo mudou, o trecho atualizado aparece marcado com ***(Atualização v1.1)*** — seja no próprio parágrafo, em um bloco logo abaixo do original, ou em seções novas (19 e 20).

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

***(Atualização v1.1) Ajuste de foco do projeto.*** Segundo a professora, a parte de matemática não é mais obrigatória. O que o projeto mantém é a ideia central: um explorador que ajuda animais em apuros e o jogador que aprende sobre a fauna. Grandezas e Medidas continuam presentes como **mecânica de jogo** nas duas fases entregues, mas deixam de ser o objetivo principal do projeto. O tema sério passa a ser a **fauna e a biodiversidade** (ver seção 18).

---

## 1. HIGH CONCEPT

### Resumo do Jogo

Animal Rescue Expedition é um jogo sério do gênero Puzzle Adventure 2D, desenvolvido para estudantes de 12 a 16 anos, com foco no ensino de conteúdos relacionados a Grandezas e Medidas. O jogador assume o papel de um jovem explorador que viaja por diferentes habitats naturais para ajudar animais a superar desafios do cotidiano. Cada fase apresenta um problema diferente, cuja solução depende da interação com o ambiente e da aplicação prática de conceitos matemáticos, como medidas de comprimento, capacidade, massa e proporcionalidade.

Ao concluir cada missão, o jogador desbloqueia uma curiosidade sobre o animal ajudado, incentivando também o aprendizado sobre biodiversidade e preservação da fauna.

O aprendizado acontece de forma integrada à jogabilidade, sem interromper a experiência com perguntas ou exercícios tradicionais.

***(Atualização v1.1)*** O foco principal do projeto deixa de ser o ensino obrigatório de Grandezas e Medidas. O jogo continua a usar medidas como mecânica nas fases entregues (comprimento em metros; massa em gramas e quilogramas), mas o objetivo central passa a ser a aventura de ajudar animais e o aprendizado sobre a fauna. Cada fase apresenta um problema diferente, cuja solução depende da interação com o ambiente; nas fases da primeira versão, essa solução usa medidas de comprimento (metros) e de massa (gramas e quilogramas). Ao concluir cada missão, o jogador desbloqueia a **ficha completa** do animal ajudado, com informações reais obtidas em fontes científicas.

### Diferencial Principal

O principal diferencial do jogo é ensinar matemática por meio das mecânicas de gameplay, em vez de utilizar questionários ou desafios de múltipla escolha.

Os conceitos de Grandezas e Medidas fazem parte da resolução dos quebra-cabeças. Para ajudar um animal, o jogador precisa interpretar o ambiente, utilizar corretamente os objetos disponíveis e resolver situações que envolvem medidas, proporções e comparação de grandezas.

Outro diferencial é a combinação entre educação matemática e curiosidades sobre animais. Cada fase representa uma espécie diferente, permitindo que o jogador amplie seus conhecimentos tanto em matemática quanto em ciências naturais.

***(Atualização v1.1)*** O principal diferencial passa a ser a combinação de **aventura de campo com ciência**: o jogador fotografa os animais com a câmera, registra as espécies no diário do explorador e só completa a ficha de cada animal depois de ajudá-lo. Os conceitos de medidas continuam sendo usados como parte da resolução dos quebra-cabeças, e não como questionário ou múltipla escolha, mas não são mais apresentados como o diferencial obrigatório do projeto.

### Experiência Principal

A experiência do jogador é baseada em exploração, observação e resolução de problemas.

Cada fase ocorre em um habitat natural diferente. Ao iniciar uma missão, o jogador encontra um animal que precisa de ajuda para realizar alguma atividade relacionada ao ambiente onde vive. Para solucionar o problema, será necessário explorar o cenário, movimentar objetos, construir caminhos, equilibrar pesos, controlar volumes de água ou utilizar outros elementos presentes na fase.

Os desafios aumentam gradativamente de complexidade, introduzindo novos conceitos matemáticos conforme o jogador progride pelos habitats.

Ao finalizar cada missão, uma curiosidade sobre o animal é desbloqueada e uma nova fase é liberada.

***(Atualização v1.1)*** Para solucionar o problema, o jogador explora o cenário, carrega objetos, constrói caminhos e equilibra pesos. Os desafios aumentam gradualmente de complexidade. Ao finalizar cada missão, a ficha do animal é completada no diário e a próxima fase é liberada. Na versão entregue, a progressão é linear entre duas fases (Floresta e Montanhas), sem mapa de seleção de habitats.

### Público-Alvo

O jogo é destinado principalmente a estudantes entre 12 e 16 anos, correspondentes aos anos finais do Ensino Fundamental.

Também pode ser utilizado como ferramenta complementar por professores de Matemática durante atividades em sala de aula ou em laboratórios de informática.

O projeto foi desenvolvido pensando em jogadores casuais, portanto utiliza controles simples, interface intuitiva e mecânicas de fácil compreensão, permitindo que estudantes com pouca experiência em jogos consigam aprender rapidamente.

***(Atualização v1.1)*** O jogo também pode ser usado por professores em atividades de sala de aula ou laboratório de informática de forma mais ampla (não apenas por professores de Matemática), alinhado ao novo foco em fauna e biodiversidade.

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

Embora possua finalidade educativa, o projeto prioriza o entretenimento, fazendo com que o conteúdo matemático seja aprendido durante a jogabilidade.

***(Atualização v1.1)*** Embora tenha finalidade educativa, o projeto prioriza o entretenimento: o conteúdo (sobre a fauna e, nas fases entregues, também sobre medidas) é aprendido durante a jogabilidade.

### Plataforma

A plataforma principal será PC (Windows), utilizando teclado e mouse como dispositivos de entrada.

***(Atualização v1.1)*** PC (Windows), com teclado. Os botões dos menus também respondem ao mouse. Engine: Godot 4.6 (GDScript).

### Público-Alvo

- Estudantes de 12 a 16 anos;
- Ensino Fundamental II;
- Professores que desejam utilizar jogos digitais como ferramenta complementar para o ensino de Matemática;
- Jogadores casuais interessados em jogos de exploração e quebra-cabeças.

***(Atualização v1.1)*** Professores que desejam utilizar jogos digitais como ferramenta complementar — inclusive para trabalhar fauna e biodiversidade, não apenas Matemática.

### Classificação Indicativa

Livre

O jogo não apresenta violência, linguagem imprópria, conteúdo sexual ou qualquer outro elemento inadequado para menores de idade.

### Monetização

O projeto possui finalidade exclusivamente acadêmica e educacional.

Não haverá sistema de monetização, compras internas, anúncios ou qualquer tipo de conteúdo pago.

Todo o conteúdo estará disponível gratuitamente ao jogador.

### Número de Jogadores

Single Player (1 jogador)

Toda a experiência foi projetada para um único jogador.

Não haverá modos cooperativos ou competitivos.

### Status do Projeto

O projeto encontra-se em desenvolvimento como atividade da disciplina Projeto Aplicado à Computação (PAC).

Durante a disciplina serão desenvolvidos:

- documentação completa do projeto (GDD);
- protótipo funcional utilizando a engine Godot;
- implementação das principais mecânicas;
- primeira versão jogável contendo os habitats planejados.

As funcionalidades previstas para versões futuras incluem novos habitats, novas espécies de animais, desafios adicionais e ampliação do sistema de curiosidades.

***(Atualização v1.1) Status atual.*** O projeto foi desenvolvido como atividade da disciplina. Até a versão 1.1 foram entregues:

- este GDD (versão 1.1);
- protótipo funcional em Godot;
- **primeira versão jogável com duas fases**: Floresta (Ponte da Tartaruga) e Montanhas (Gangorra da Cabra), tela inicial, menu de pausa e tela final;
- câmera e diário do explorador;
- 58 testes automatizados (regras, fluxo das fases, diário e telas).

Ficam para versões futuras: os habitats Oceano e Savana, novas espécies, mapa de seleção de habitats, música e efeitos sonoros e ampliação das fichas. O estado de cada item está no Apêndice A.

---

## 3. PILARES DE DESIGN

Os pilares de design representam os princípios fundamentais que orientam todas as decisões de desenvolvimento do jogo. Toda mecânica, fase, interface ou elemento visual deve contribuir para fortalecer esses pilares.

Para o projeto Animal Rescue Expedition foram definidos cinco pilares.

### Pilar 1 — Exploração e Descoberta

**Descrição**

A exploração é o principal elemento da experiência do jogador.

Cada fase representa um habitat diferente, permitindo conhecer novos ambientes naturais e diferentes espécies animais. O jogador não recebe imediatamente a solução do desafio; antes, deve observar o cenário, identificar os elementos disponíveis e compreender como o ambiente funciona.

A exploração incentiva a curiosidade e evita que a jogabilidade se torne repetitiva.

**Influência no jogo**

Este pilar influencia diretamente:

- organização das fases;
- disposição dos objetos interativos;
- descoberta dos animais;
- desbloqueio de curiosidades;
- progressão entre habitats.

**Exemplos:**

- explorar uma floresta até encontrar uma tartaruga;
- observar um rio antes de construir uma ponte;
- descobrir caminhos alternativos.

***(Atualização v1.1)*** Exemplos também incluem observar o rio antes de construir a ponte e descobrir como alcançar uma plataforma alta na fase das Montanhas.

### Pilar 2 — Aprendizagem Integrada

**Descrição**

O conteúdo matemático não aparece como perguntas ou exercícios.

O aprendizado acontece naturalmente durante a resolução dos desafios.

Cada mecânica foi desenvolvida para exigir a utilização de conceitos relacionados às Grandezas e Medidas sem interromper a experiência de jogo.

O jogador aprende enquanto joga.

**Influência no jogo**

Este pilar define todas as mecânicas principais.

**Exemplos:**

- utilizar tábuas com comprimentos diferentes para construir uma ponte;
- distribuir pesos corretamente para equilibrar uma plataforma;
- controlar a quantidade de água necessária para encher um reservatório;
- planejar percursos considerando distância e velocidade.

Em nenhum momento o jogo apresenta uma tela perguntando qual é a resposta correta.

***(Atualização v1.1)*** O aprendizado acontece naturalmente durante a resolução dos desafios. O conteúdo de medidas é uma mecânica das fases, e o aprendizado sobre os animais acontece pela câmera, pelo diário e pelas fichas. Exemplos entregues: somar o comprimento dos troncos para fechar a ponte; somar os pesos das pedras para levantar a rampa da cabra. Os exemplos de reservatório e velocidade permanecem como ideias para habitats futuros.

### Pilar 3 — Resolução de Problemas

**Descrição**

Cada fase apresenta um problema diferente.

Não existe apenas um objeto interativo, mas um conjunto de elementos que devem ser observados antes da solução.

O jogador precisa interpretar o ambiente e experimentar possibilidades.

Esse processo estimula o raciocínio lógico e a criatividade.

**Influência no jogo**

Este pilar influencia:

- level design;
- organização dos puzzles;
- progressão da dificuldade;
- interação com objetos.

**Exemplos:**

- mover troncos;
- empurrar pedras;
- construir caminhos;
- controlar mecanismos.

***(Atualização v1.1)*** Exemplos entregues: coletar troncos e construir a ponte; carregar pedras e equilibrar a gangorra.

### Pilar 4 — Curiosidade Científica

**Descrição**

Além da matemática, o jogo também busca despertar interesse pela biodiversidade.

Cada animal encontrado possui uma ficha contendo informações reais obtidas em fontes científicas.

Essas informações são desbloqueadas somente após a conclusão da missão.

Dessa forma, o jogador é incentivado a continuar explorando para completar sua coleção de espécies.

**Influência no jogo**

Esse pilar define:

- sistema de coleção de animais;
- tela de curiosidades;
- recompensas;
- progressão do jogo.

Cada fase apresenta uma espécie diferente.

**Exemplos:**

- tartaruga;
- arara;
- capivara;
- lobo-guará.

***(Atualização v1.1)*** Cada animal tem uma ficha com informações reais, obtidas em fontes científicas e **citadas na própria ficha**. A ficha completa só é liberada depois que a missão é concluída; antes disso o diário mostra apenas o que o jogador viu (espécie observada pela câmera). Isso incentiva a completar a coleção de espécies. Exemplos da versão entregue: tartaruga e cabra-montesa. Os exemplos arara, capivara e lobo-guará permanecem como ideias futuras; o planejamento atual de habitats usa tartaruga, golfinho, cabra-montesa e elefante (seção 9).

### Pilar 5 — Simplicidade e Acessibilidade

**Descrição**

O jogo foi projetado para estudantes entre 12 e 16 anos.

As mecânicas precisam ser fáceis de aprender.

Os controles utilizam apenas teclado e mouse, evitando comandos complexos.

As interfaces apresentam poucas informações simultaneamente, permitindo que o foco permaneça na resolução dos desafios.

**Influência no jogo**

Este pilar influencia:

- interface;
- HUD;
- controles;
- tutoriais;
- organização visual.

O objetivo é permitir que qualquer jogador compreenda rapidamente como jogar.

---

## 4. CORE GAMEPLAY

### O que o jogador faz

O jogador controla um explorador que viaja por diferentes habitats naturais para ajudar animais a completar tarefas do cotidiano.

Cada fase apresenta um animal diferente e um desafio relacionado ao ambiente onde ele vive. Para resolver esse desafio, o jogador deve explorar o cenário, interagir com objetos e utilizar corretamente conceitos de Grandezas e Medidas.

Após concluir a tarefa, uma curiosidade sobre o animal é desbloqueada e a próxima fase fica disponível.

***(Atualização v1.1)*** Para resolver o desafio, o jogador explora o cenário, interage com objetos e — nas fases entregues — aplica conceitos de medidas. Após concluir a tarefa, a ficha do animal é desbloqueada e a próxima fase fica disponível (ou a tela final, depois da última fase).

### Como joga

1. O jogador escolhe um habitat no mapa.
2. A fase é carregada.
3. O jogador explora o cenário.
4. Encontra o animal da missão.
5. Observa o problema apresentado.
6. Interage com os objetos do ambiente.
7. Resolve o puzzle utilizando as mecânicas da fase.
8. O animal completa sua tarefa.
9. O jogador recebe uma curiosidade sobre o animal.
10. A próxima fase é desbloqueada.

***(Atualização v1.1) Fluxo da primeira versão entregue:***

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

*(O mapa de seleção de habitats permanece planejado para versões futuras.)*

### Objetivo Principal

Completar os desafios de cada habitat ajudando os animais por meio da resolução de puzzles que utilizam conceitos de Grandezas e Medidas, desbloqueando novas fases e ampliando a coleção de curiosidades sobre os animais.

***(Atualização v1.1)*** Completar os desafios de cada habitat ajudando os animais e ampliando o diário de espécies. Nas fases entregues, os puzzles utilizam conceitos de medidas; o objetivo principal do projeto, porém, é a ajuda aos animais e o aprendizado sobre a fauna.

### Fluxograma do Gameplay Principal

```
MENU PRINCIPAL
     │
     ▼
SELEÇÃO DO HABITAT
     │
     ▼
INÍCIO DA FASE
     │
     ▼
EXPLORAR O AMBIENTE
     │
     ▼
ENCONTRAR O ANIMAL
     │
     ▼
IDENTIFICAR O DESAFIO
     │
     ▼
INTERAGIR COM OBJETOS DO CENÁRIO
     │
     ▼
┌──────────► RESOLVER O PUZZLE
│                  │
│        ┌─────────┴─────────┐
│        ▼                   ▼
└── Desafio incompleto   Desafio concluído
                               │
                               ▼
                    ANIMAL REALIZA A TAREFA
                               │
                               ▼
              DESBLOQUEAR CURIOSIDADE DO ANIMAL
                               │
                               ▼
                   DESBLOQUEAR PRÓXIMA FASE
                               │
                               ▼
                        RETORNO AO MAPA
```

***(Atualização v1.1) Fluxograma da versão entregue:***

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

O jogador encontra tábuas espalhadas pelo cenário. Cada tábua possui um comprimento diferente. O rio possui um espaço fixo que deve ser coberto para formar uma ponte.

O jogador deve selecionar e posicionar as tábuas até que a ponte tenha o comprimento necessário. Quando a ponte estiver completa, a tartaruga atravessa o rio, a missão é concluída e uma curiosidade sobre a espécie é exibida.

***(Atualização v1.1)*** O jogador encontra troncos espalhados pelo cenário, cada um com um comprimento escrito (3 m, 3 m e 4 m). O rio exige uma ponte de exatamente 6 m. O jogador coleta os troncos certos e vai até a margem para construir a ponte. Quando o total é 6 m, a ponte aparece, a tartaruga atravessa, a missão termina e a ficha da espécie é mostrada. Se o total passar de 6 m, os troncos voltam para uma nova tentativa.

---

## 5. MECÂNICAS

### 5.1 Movimentação

**Objetivo**

Permitir que o jogador explore os habitats e interaja com os elementos do cenário.

**Funcionamento**

Passo 1: O jogador pressiona as teclas W, A, S ou D.  
Passo 2: O personagem se movimenta na direção correspondente.  
Passo 3: Ao soltar a tecla, o personagem retorna para a animação Idle.

***(Atualização v1.1)*** O jogo é de plataforma 2D. **A** e **D** (ou as setas) movem o personagem para os lados; **Espaço**, **W** ou a seta para cima fazem o personagem pular. Ao soltar as teclas, o personagem volta à animação Idle. A versão 1.0 previa W, A, S e D com movimento em quatro direções, mas as fases entregues são de plataforma e não precisam do movimento vertical contínuo.

### 5.2 Interação com Objetos

**Objetivo**

Permitir que o jogador utilize objetos necessários para resolver os desafios.

**Funcionamento**

Passo 1: O jogador aproxima-se de um objeto interativo.  
Passo 2: O objeto é destacado visualmente.  
Passo 3: O jogador pressiona E.  
Passo 4: A ação correspondente é executada.

**Exemplos:**

- mover uma pedra;
- empurrar um tronco;
- girar uma válvula;
- posicionar uma tábua.

***(Atualização v1.1)*** Exemplos entregues: coletar um tronco, construir a ponte, pegar uma pedra, largar uma pedra, ajudar o animal. Quando o jogador se aproxima, aparece um aviso com a tecla.

**Carregar pedras (Fase 2).** Com uma pedra nas mãos, o jogador anda mais devagar (70% da velocidade) e a tecla **E** passa a largar a pedra. Só dá para largar com os pés no chão. Largada sobre a gangorra, a pedra fica na tábua; em outro lugar, fica no chão.

### 5.3 Resolução de Puzzles

**Objetivo**

Resolver o desafio apresentado pelo habitat.

**Funcionamento**

Passo 1: O jogador observa o problema.  
Passo 2: Explora o cenário.  
Passo 3: Identifica os objetos disponíveis.  
Passo 4: Utiliza esses objetos corretamente.  
Passo 5: Quando todas as condições forem atendidas, o puzzle é concluído.

***(Atualização v1.1)*** O jogador usa os objetos e soma os valores. Erros não são punidos com tela de derrota. Na Fase 1, passar do comprimento devolve os troncos para nova tentativa. Na Fase 2, cair no abismo faz o explorador voltar à margem (e a pedra que ele carregava volta ao lugar de origem).

### 5.4 Ajuda ao Animal

**Objetivo**

Permitir que o animal complete sua tarefa após a resolução do puzzle.

**Funcionamento**

Passo 1: O puzzle é resolvido.  
Passo 2: O caminho do animal é liberado.  
Passo 3: O animal executa uma animação.  
Passo 4: A missão é considerada concluída.

***(Atualização v1.1)*** Na versão entregue: a tartaruga atravessa a ponte; a cabra, ao ser ajudada, desce da plataforma e vai embora.

### 5.5 Sistema de Curiosidades

**Objetivo**

Apresentar informações sobre os animais encontrados durante o jogo.

**Funcionamento**

Passo 1: A missão é concluída.  
Passo 2: Uma tela é exibida.  
Passo 3: O jogador visualiza uma curiosidade sobre o animal.  
Passo 4: A ficha do animal é adicionada à coleção.

***(Atualização v1.1)*** Ao concluir a missão, uma tela mostra a ficha do animal: imagem, nome popular, nome científico, habitat, alimentação, curiosidade e **fonte da informação**. A ficha tem dois botões: **Jogar de novo** (recarrega a fase) e **Próxima fase** (ou **Concluir expedição**, na última fase). O animal é registrado como *ajudado* no diário.

### 5.6 Progressão entre Fases

**Objetivo**

Controlar o avanço do jogador.

**Funcionamento**

Passo 1: A missão é concluída.  
Passo 2: A fase recebe o status de concluída.  
Passo 3: O próximo nível é desbloqueado.  
Passo 4: O jogador retorna ao mapa de habitats.

***(Atualização v1.1)*** Passo 1: a missão é concluída e a ficha é mostrada. Passo 2: o jogador escolhe a próxima fase ou, depois da última, a tela final. O retorno ao mapa de habitats permanece planejado para quando houver mais habitats.

### 5.7 Mensagens e dicas (HUD)

***(Novo na v1.1, atendendo ao feedback.)*** A HUD mostra o **objetivo atual**, que muda conforme a situação do jogador, e mensagens curtas de feedback. Exemplos da Fase 1: "Muito bem! Agora vá até a margem do rio e construa a ponte (tecla E)" só aparece com exatamente 6 m; com mais de 6 m aparece "Passou de 6 m (você tem 7 m). Vá até a margem e aperte E para devolver os troncos e tentar de novo". Na Fase 2, a HUD informa se o lado da cabra está subindo ou descendo e avisa quando a rampa chegou à plataforma. A Fase 2 não mostra os totais de peso: o jogador precisa somar sozinho.

### 5.8 Câmera e diário do explorador

***(Novo na v1.1.)*** A tecla **F** fotografa o animal que estiver na tela. Quando há um animal visível, aparece sobre ele o aviso "Fotografar (F)"; sem animal na tela, o jogo avisa que não há nada para fotografar. A tecla **J** abre o diário, um caderno de duas páginas (A/D ou setas viram a página; J ou Esc fecham).

Cada espécie tem um dos três estados:

| Estado | Como se chega | O que o diário mostra |
|---|---|---|
| Não vista | ainda não encontrada | nome escondido ("???") e foto em silhueta |
| Observada | o jogador a fotografou | nome e foto; uma dica diz que é preciso ajudar o animal para completar a ficha |
| Ajudada | a missão foi concluída | ficha completa, com a fonte |

### 5.9 Pausa

***(Novo na v1.1.)*** A tecla **Esc** abre o menu de pausa, com os controles e as opções **Continuar**, **Recomeçar a fase** e **Menu inicial**. A pausa não abre sobre a introdução, a ficha ou o diário.

---

## 6. SISTEMAS

### 6.1 Sistema de Missões

**Objetivo**

Gerenciar o progresso do jogador durante cada fase.

**Funcionamento**

Cada fase possui apenas uma missão principal. A missão é iniciada automaticamente quando o jogador entra na fase.

Ao cumprir todas as condições do desafio, a missão é concluída e o próximo nível é desbloqueado.

**Fluxo**

```
Entrar na fase
     │
     ▼
Receber missão
     │
     ▼
Resolver desafio
     │
     ▼
Missão concluída
     │
     ▼
Desbloquear próxima fase
```

***(Atualização v1.1)*** A missão começa depois do quadro de objetivo. Ao cumprir as condições do desafio, a missão é concluída e a ficha do animal é exibida.

```
Entrar na fase → Ler o objetivo → Resolver o desafio → Missão concluída → Ficha do animal
```

### 6.2 Sistema de Progressão

A progressão acontece de forma linear.

O jogador deve concluir uma fase para desbloquear a seguinte.

Cada conjunto de fases pertence a um habitat específico.

**Exemplo:**

```
Floresta
│
├── Fase 1
├── Fase 2
├── Fase 3
▼
Oceano
│
├── Fase 1
├── Fase 2
▼
Montanhas
│
├── Fase 1
├── Fase 2
▼
Savana
```

***(Atualização v1.1)*** Na versão entregue a progressão é linear: Fase 1 (Floresta) → Fase 2 (Montanhas) → tela final. A estrutura completa planejada por habitat continua a mesma da versão 1.0 e está na seção 10.

### 6.3 Sistema de Curiosidades

Ao concluir uma missão, uma ficha é adicionada ao catálogo do jogador.

Cada ficha contém:

- Nome popular
- Nome científico
- Habitat
- Alimentação
- Curiosidade

O jogador pode acessar essas informações pelo menu principal.

***(Atualização v1.1)*** Cada ficha contém também a **fonte**. O jogador consulta as fichas no diário (tecla J, ou botão da tela inicial e da tela final).

### 6.4 Sistema de Interação

Objetos interativos possuem uma área de colisão.

Quando o jogador entra nessa área:

- o objeto é destacado;
- o botão de interação aparece na tela;
- ao pressionar E, a ação é executada.

### 6.5 Sistema de Salvamento

Para o protótipo será utilizado salvamento automático.

Serão armazenados:

- fases concluídas;
- habitats desbloqueados;
- curiosidades obtidas.

***(Atualização v1.1)*** O diário é salvo automaticamente a cada mudança (arquivo `journal.json` na pasta de dados do jogo). Cada nova expedição, iniciada pelo botão **Jogar**, começa com o diário em branco. O progresso entre fases não é salvo: a versão atual é curta e as fases são jogadas em sequência. Salvar fases concluídas e habitats desbloqueados permanece previsto para quando existir o mapa de habitats.

### 6.6 Fluxo entre telas

***(Novo na v1.1.)*** Um gerenciador central define a ordem das telas e faz a troca com um fade rápido: **Tela inicial → Fase 1 → Fase 2 → Tela final**. A tela final leva de volta ao início ou a uma nova expedição.

---

## 7. CORE GAME LOOP

O Core Game Loop representa o ciclo principal da experiência do jogador.

Durante todo o jogo esse ciclo será repetido.

**Diagrama**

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
Receber Curiosidade/Recompensa
     │
     ▼
Desbloquear Nova Fase
     │
     └──────────────┐
                    ▼
                 Explorar
```

**Descrição**

**Explorar**  
O jogador percorre o habitat observando o ambiente.

**Encontrar um animal**  
Cada fase possui um animal que necessita de ajuda.

**Resolver o desafio**  
O jogador utiliza os objetos disponíveis para solucionar o problema.

**Completar a missão**  
Após resolver o puzzle, o animal realiza sua tarefa.

**Receber recompensa**  
É exibida uma curiosidade sobre o animal.

**Desbloquear nova fase**  
O próximo desafio fica disponível.

***(Atualização v1.1)*** Ao receber a recompensa, é exibida a ficha do animal, com a fonte. Depois da última fase, em vez de desbloquear nova fase, o jogo abre a tela final.

---

## 8. PROGRESSÃO

O jogo possui progressão linear.

Os habitats são desbloqueados conforme o jogador conclui as fases anteriores.

**Estrutura**

```
Habitat 1
↓
Habitat 2
↓
Habitat 3
↓
Habitat 4
```

### Progressão de dificuldade

**Habitat 1 — Floresta**

Objetivo: apresentar os controles e ensinar as mecânicas básicas.

Conteúdos trabalhados:

- comprimento;
- distância.

**Habitat 2 — Oceano**

Introduz:

- capacidade;
- volume;
- comparação de quantidades.

**Habitat 3 — Montanhas**

Introduz:

- massa;
- equilíbrio;
- peso.

**Habitat 4 — Savana**

Combina todos os conceitos aprendidos anteriormente.

***(Atualização v1.1) Progressão da versão entregue e ordem revisada:***

| Habitat | Situação | Conteúdos |
|---|---|---|
| 1 — Floresta | **Entregue (Fase 1)** | comprimento (metros); soma de medidas |
| 2 — Montanhas | **Entregue (Fase 2)** | massa (gramas e quilogramas); equilíbrio; conversão 1 kg = 1000 g |
| 3 — Oceano | Planejado | capacidade; volume; comparação de quantidades |
| 4 — Savana | Planejado | combina os conceitos anteriores |

Na versão 1.0 as Montanhas eram o terceiro habitat; foram antecipadas para a segunda fase para acrescentar o desafio de medidas pedido pela professora. O Oceano passa a ser o terceiro.

**Progressão de dificuldade dentro da versão entregue**

| | Fase 1 — Ponte | Fase 2 — Gangorra |
|---|---|---|
| Objetos | 3 troncos (3 m, 3 m, 4 m) | 4 pedras (500 g, 2 kg, 1 kg, 500 g) |
| Operação | somar até um alvo exato (6 m) | somar de um lado e comparar com o outro (diferença de 3 kg) |
| Unidades | uma só (m) | duas (g e kg), com conversão |
| Soluções | uma | duas (2 kg + 1 kg, ou 2 kg + 500 g + 500 g) |
| Totais na tela | sim ("Progresso: X / Y") | não, o jogador soma sozinho |
| Erro | troncos voltam | pedras podem ser trocadas; cair no abismo volta à margem |

Os ajustes de dificuldade já previstos para as próximas versões estão na seção 20.5.

---

## 9. PERSONAGENS

### Protagonista

**Nome**  
Explorador (nome provisório)

**Descrição**  
Jovem pesquisador apaixonado por animais.

Sua missão é viajar por diferentes habitats registrando espécies e ajudando os animais em tarefas do cotidiano.

**Habilidades**

- caminhar;
- interagir com objetos;
- mover elementos do cenário;
- resolver puzzles.

***(Atualização v1.1)*** Habilidades entregues: caminhar, pular, interagir com objetos, carregar pedras, fotografar animais, consultar o diário.

### Animais

Cada fase possui um animal diferente.

Os animais não acompanham o jogador.

Eles permanecem em um ponto específico aguardando ajuda.

Após o desafio ser resolvido, executam uma pequena animação relacionada à missão.

**Animais planejados**

| Habitat | Animal |
|---|---|
| Floresta | Tartaruga |
| Oceano | Golfinho |
| Montanhas | Cabra-montesa |
| Savana | Elefante |

***(Atualização v1.1)***

| Habitat | Animal | Nome científico | Situação |
|---|---|---|---|
| Floresta | Tartaruga | Ordem Testudines | **Entregue** |
| Montanhas | Cabra-montesa | *Capra pyrenaica* | **Entregue** |
| Oceano | Golfinho | Família Delphinidae | Planejado |
| Savana | Elefante | *Loxodonta africana* | Planejado |

---

## 10. MUNDO E LEVEL DESIGN

O mundo é dividido em habitats naturais.

Cada habitat possui identidade visual própria e desafios relacionados às características do ambiente.

**Estrutura**

```
Mapa Principal
├── Floresta
│   ├── Fase 1
│   ├── Fase 2
│   └── Fase 3
│
├── Oceano
│   ├── Fase 1
│   ├── Fase 2
│
├── Montanhas
│   ├── Fase 1
│   ├── Fase 2
│
└── Savana
    ├── Fase 1
    └── Fase 2
```

***(Atualização v1.1)*** Situação atual:

```
Habitats
├── Floresta   (Fase 1 entregue; fases 2 e 3 planejadas)
├── Montanhas  (Fase 1 entregue; fase 2 planejada)
├── Oceano     (planejado)
└── Savana     (planejado)
```

O mapa principal de seleção permanece planejado. Na versão entregue as fases são jogadas em sequência a partir da tela inicial.

### Estrutura de uma fase

Toda fase segue o mesmo padrão.

```
Entrada
↓
Área de exploração
↓
Animal
↓
Puzzle
↓
Área liberada
↓
Conclusão
```

***(Atualização v1.1)*** Na prática entregue:

```
Quadro de objetivo → Área de exploração → Animal → Puzzle → Área liberada → Ficha
```

### Fase 1 — A Ponte da Tartaruga (Floresta)

***(Atualização v1.1 — fase entregue.)***

- **Cenário:** margem esquerda com três troncos, rio no meio e margem direita com a tartaruga.
- **Missão:** formar uma ponte de 6 m.
- **Objetos:** troncos com o comprimento escrito (3 m, 3 m e 4 m).
- **Regras:** o jogador coleta os troncos (E), vai à margem e constrói a ponte (E). Se o total for 6 m, a ponte aparece e a tartaruga atravessa. Se passar, os troncos voltam para nova tentativa. Se faltar, a HUD diz quanto falta.
- **Aprendizado:** soma de comprimentos em metros; a tartaruga e a ficha da espécie.
- **Papel:** introdução do jogo, dos controles e da lógica de "somar para resolver".

### Fase 2 — A Gangorra da Cabra (Montanhas)

***(Atualização v1.1 — fase entregue; adaptação do desafio de medidas pedido pela professora.)***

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

O jogador controla um jovem explorador que viaja por diferentes habitats naturais estudando a fauna local. Durante suas expedições, encontra animais que precisam de ajuda para realizar tarefas comuns do seu dia a dia.

Esses problemas não representam situações de perigo, mas desafios naturais do ambiente, como atravessar um rio, alcançar alimento ou acessar outra área do habitat.

Ao ajudar os animais, o explorador registra informações sobre cada espécie em seu catálogo, ampliando seu conhecimento sobre a biodiversidade.

### Introdução

Ao iniciar o jogo, o personagem recebe a missão de percorrer diferentes habitats para completar seu catálogo de animais.

Cada habitat possui desafios próprios e apresenta espécies diferentes.

Conforme novas missões são concluídas, novos habitats são desbloqueados.

***(Atualização v1.1)*** Ao iniciar o jogo, o explorador recebe a missão de percorrer habitats para completar seu diário de animais. Cada fase começa com um quadro que apresenta o animal e o desafio. Na versão entregue, as duas fases são jogadas em sequência; o desbloqueio de novos habitats pelo mapa permanece planejado.

### Desenvolvimento

Durante a exploração, o jogador encontra um animal e observa o desafio que precisa ser resolvido.

Após solucionar o problema utilizando os objetos do cenário, o animal consegue completar sua atividade normalmente.

Como recompensa, o jogador registra uma nova espécie em seu catálogo e segue sua jornada.

### Final

Após concluir todos os habitats, o catálogo de animais estará completo.

O jogador poderá revisitar qualquer fase para encontrar novamente os animais e consultar suas curiosidades.

***(Atualização v1.1)*** Na versão entregue, depois da Fase 2 aparece a tela **Expedição concluída!**, com os animais ajudados. Em versões futuras, após todos os habitats, o diário estará completo e o jogador poderá revisitar qualquer fase.

---

## 12. INTERFACE (UI)

A interface foi projetada para ser simples, ocupando pouco espaço na tela para não interferir na exploração do cenário.

### HUD

A HUD será composta por:

- Barra superior com o nome da fase;
- Objetivo atual;
- Botão de pausa;
- Botão de interação quando próximo de um objeto.

**Wireframe — Gameplay**

```
┌────────────────────────────────────────────┐
│ Floresta                         Pausa (ESC) │
├────────────────────────────────────────────┤
│                                              │
│                                              │
│                   CENÁRIO                    │
│                                              │
│                                              │
├────────────────────────────────────────────┤
│ Objetivo: Ajude a tartaruga atravessar o rio │
└────────────────────────────────────────────┘
```

***(Atualização v1.1) HUD entregue:***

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

### Tela Inicial

**Elementos:**

- Logo do jogo;
- Botão Jogar;
- Botão Catálogo;
- Configurações;
- Sair.

**Wireframe**

```
#########################################
        ANIMAL RESCUE EXPEDITION
              [ JOGAR ]
            [ CATÁLOGO ]
          [ CONFIGURAÇÕES ]
              [ SAIR ]
#########################################
```

***(Atualização v1.1)*** Resolve o ponto levantado pela professora: o jogo abre direto em uma tela com cenário (céu, montanhas, chão, o explorador, a tartaruga e a cabra), o título e quatro botões:

- **Jogar:** começa uma expedição nova na Fase 1.
- **Como jogar:** explica o jogo e lista as teclas.
- **Diário do explorador:** abre o diário (equivalente ao antigo "Catálogo").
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

A opção "Configurações" permanece planejada para uma versão futura. A seleção de habitat não é necessária enquanto há só duas fases em sequência.

### Tela de Seleção de Habitat

O jogador escolhe o habitat desejado.

Habitats bloqueados aparecem escurecidos.

```
┌──────────────────────────┐
         FLORESTA
          OCEANO
        MONTANHAS
          SAVANA
└──────────────────────────┘
```

***(Atualização v1.1)*** Esta tela permanece **planejada**. Na versão entregue, a ordem é tela inicial → Fase 1 → Fase 2 → tela final.

### Quadro de objetivo

***(Novo na v1.1.)*** Ao entrar na fase, um quadro explica o objetivo, as unidades e as teclas. O jogo só começa depois que o jogador confirma (botão ou tecla E).

### Menu de pausa

***(Novo na v1.1.)*** Título "Jogo pausado", lista de teclas e três botões: Continuar, Recomeçar a fase, Menu inicial.

### Diário do explorador

***(Novo na v1.1; evolui o antigo Catálogo.)*** Caderno de duas páginas. A esquerda traz o índice das espécies com a situação de cada uma; a direita traz a foto, o nome e, para espécies ajudadas, a ficha completa com a fonte.

### Tela de Curiosidade

Após concluir uma missão, será exibida uma ficha do animal.

**Informações:**

- imagem;
- nome;
- nome científico;
- habitat;
- alimentação;
- curiosidade.

***(Atualização v1.1)*** Informações: imagem, nome, nome científico, habitat, alimentação, curiosidade e **fonte**. Botões: **Jogar de novo** e **Próxima fase** (ou **Concluir expedição**).

### Tela final

***(Novo na v1.1.)*** Mostra "Expedição concluída!", uma ficha pequena de cada animal com a situação (Ajudada) e um resumo do que foi usado (comprimentos em metros e pesos em gramas e quilos). Botões: Jogar de novo, Diário do explorador, Menu inicial e Sair.

---

## 13. DIREÇÃO DE ARTE

### Estilo Visual

O jogo utilizará gráficos 2D em estilo cartoon.

Os personagens possuem proporções simplificadas e cores vibrantes para tornar a experiência agradável ao público-alvo.

***(Atualização v1.1)*** Os animais são desenhados no mesmo estilo (a tartaruga e a cabra-montesa) para formar um conjunto coerente.

### Paleta de Cores

Cada habitat possui uma identidade visual.

| Habitat | Cores predominantes |
|---|---|
| Floresta | Verde e marrom |
| Oceano | Azul e turquesa |
| Montanhas | Cinza e branco |
| Savana | Amarelo e laranja |

***(Atualização v1.1)*** Montanhas: cinza, azul-acinzentado e branco, com terra e grama.

### Cenários

Os cenários serão compostos por:

- árvores;
- rios;
- pedras;
- vegetação;
- montanhas;
- areia;
- água.

Os elementos visuais também auxiliam o jogador a identificar quais objetos fazem parte do puzzle.

***(Atualização v1.1)*** Exemplos: o peso escrito nas pedras e o tamanho e a cor delas, que aumentam com o peso.

### Personagens

Todos os personagens possuem animações simples.

O protagonista utiliza roupas de explorador.

Os animais são inspirados em espécies reais.

### Moodboard

Sugestão de referências visuais:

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
| Interact | Interagindo com objetos |

***(Atualização v1.1)*** Idle, Run e Jump estão entregues. Interact permanece planejado.

### Animais

Cada animal possuirá:

| Nome | Descrição |
|---|---|
| Idle | Animal parado |
| Happy | Animal realiza sua tarefa |
| Celebrate | Animação após concluir a missão |

***(Atualização v1.1)*** Idle está entregue (imagem fixa). Happy/Celebrate está parcial: a tartaruga atravessa a ponte com balanço; a cabra desce da plataforma e some.

---

## 15. ÁUDIO

### Música

Cada habitat terá uma música ambiente.

**Exemplos:**

**Floresta**

- sons de pássaros;
- vento;
- folhas.

**Oceano**

- ondas;
- gaivotas;
- água.

**Montanhas**

- vento forte;
- ambiente calmo.

**Savana**

- pássaros;
- insetos;
- vento.

### Efeitos Sonoros

| Evento | Som |
|---|---|
| Caminhar | Passos |
| Interação | Clique |
| Puzzle resolvido | Som de sucesso |
| Missão concluída | Fanfarra curta |
| Botão | Clique de interface |

***(Atualização v1.1)*** O áudio **não foi implementado** na versão 1.1 e está previsto para a próxima versão.

---

## 16. INTELIGÊNCIA ARTIFICIAL

Os animais possuem comportamento simples.

Eles permanecem aguardando até que o desafio seja resolvido.

Após isso, executam a ação correspondente.

### FSM (Finite State Machine)

```
Idle
 │
 Jogador aceita missão
 │
 ▼
Aguardando
 │
 Puzzle resolvido
 │
 ▼
Executando tarefa
 │
 Tarefa concluída
 │
 ▼
Missão Finalizada
```

***(Atualização v1.1)*** Na versão entregue, a tartaruga fica parada até a ponte aparecer, atravessa até a outra margem e libera a ficha. A cabra fica na plataforma até o jogador chegar a ela e apertar E; então desce e some.

```
Aguardando ── puzzle resolvido ──▶ Executando tarefa ──▶ Missão finalizada
```

---

## 17. GAMEPLAY EXAMPLE

**Habitat**  
Floresta

**Animal**  
Tartaruga

**Objetivo**  
Ajudar a tartaruga a atravessar um rio.

**Descrição**

Ao entrar na fase, o jogador encontra uma tartaruga parada diante de um rio.

Durante a exploração, observa que existem troncos espalhados pelo cenário.

O jogador deve mover esses troncos até formar uma ponte contínua.

Quando todos os troncos estiverem posicionados corretamente, a tartaruga atravessa o rio automaticamente.

Após atravessar, o jogador recebe uma curiosidade sobre a espécie e desbloqueia a próxima fase.

***(Atualização v1.1)*** Os troncos têm comprimentos escritos (3 m, 3 m e 4 m) e a ponte precisa somar exatamente 6 m. Depois da travessia, a ficha completa é exibida, com os botões Jogar de novo e Próxima fase.

### Exemplo adicional — Montanhas

***(Novo na v1.1.)***

**Habitat:** Montanhas. **Animal:** Cabra-montesa. **Objetivo:** ajudar a cabra a descer da plataforma.

Ao entrar na fase, o jogador vê a cabra numa plataforma alta, do outro lado de um abismo. Na margem há quatro pedras com os pesos escritos: 500 g, 2 kg, 1 kg e 500 g. Ele observa que a gangorra sobre o abismo inclina com o peso. Carrega a pedra de 2 kg até a tábua e vê o lado da cabra subir um pouco. Soma mentalmente (2 kg + 1 kg = 3 kg), larga a de 1 kg e a tábua vira uma rampa. Ele sobe a rampa, aperta E perto da cabra e ela desce da plataforma. Aparece a ficha da cabra-montesa.

---

## 18. TEMA SÉRIO

O tema educacional do jogo é Grandezas e Medidas, conforme os conteúdos propostos para estudantes do Ensino Fundamental II.

Os conceitos matemáticos são utilizados para resolver os desafios das fases, sempre integrados às mecânicas de exploração e interação com o ambiente.

Os principais conteúdos abordados são:

- medidas de comprimento;
- capacidade;
- massa;
- velocidade;
- proporcionalidade;
- conversão de unidades.

O jogador aprende ao aplicar esses conhecimentos para solucionar os desafios encontrados durante a exploração dos habitats.

***(Atualização v1.1)*** O tema sério do jogo passa a ser a **fauna e a biodiversidade**: o jogador conhece animais reais, seus habitats e hábitos e confere as fontes das informações. Grandezas e Medidas continuam presentes como **mecânica de apoio**, conforme os conteúdos do Ensino Fundamental II, mas não são mais obrigatórias para o conceito do jogo. Ajuste de foco após a orientação da professora.

Conteúdos de medidas trabalhados na versão entregue:

- medidas de comprimento (m);
- medidas de massa (g e kg);
- soma e comparação de grandezas;
- conversão de unidades (1 kg = 1000 g).

Conteúdos previstos para versões futuras: capacidade, velocidade, proporcionalidade e conversões com centímetros e metros.

---

## 19. ANÁLISE COMPARATIVA

***(Novo na v1.1, atendendo ao pedido da professora de uma comparação curta com dois jogos parecidos.)***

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
- **Dificuldade (a partir de *Zoombinis*):** dar mais de um nível dentro do mesmo desafio, em vez de só criar fases novas. Por exemplo, repetir a gangorra com mais pedras e um alvo maior (seção 20.5).
- **Coleção (a partir de *Alba*):** o diário com a situação de cada espécie já existe e funciona como motivo para voltar a jogar.

---

## 20. TESTE COM JOGADOR DE PRIMEIRA VIAGEM

***(Novo na v1.1.)*** A professora pediu um teste com alguém jogando pela primeira vez, para decidir **onde colocar as dicas** e **como aumentar a dificuldade**.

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
|---|---|---|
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
| Animações Interact e Happy/Celebrate | Planejado / parcial |
| Música e efeitos sonoros | Planejado |
| Teste com jogador de primeira viagem | **Pendente** (roteiro na seção 20) |

## APÊNDICE B — Fontes

### Fichas dos animais

As fontes abaixo são as mesmas citadas no campo "Fonte" de cada ficha dentro do jogo (arquivo `scripts/core/species_db.gd`).

- *Tartaruga:* Mitchell e Buhlmann, Virginia Tech (publicação 420-529); Zoológico de San Diego (Animals & Plants).
- *Cabra-montesa:* Lista Vermelha da IUCN (*Capra pyrenaica*, Herrero et al., 2024); Galemys, v. 39 (dieta no Parque Nacional da Peneda-Gerês).

### Análise comparativa

- GAME INFORMER. *Alba: A Wildlife Adventure Review*. Disponível em: <https://gameinformer.com/review/alba-a-wildlife-adventure/alba-a-wildlife-adventure-review-a-good-deed>.
- KEENGAMER. *Alba: A Wildlife Adventure: Beginner's Guide*. Disponível em: <https://www.keengamer.com/articles/guides/alba-a-wildlife-adventure-beginners-guide/>.
- TERC. *Zoombinis: Detailed Guide*. Disponível em: <https://www.terc.edu/zoombinis/wp-content/uploads/sites/16/2021/01/ZoombinisDetailedGuide.pdf>.
- TERC. *Zoombinis: Educational Benefits & Puzzle-Solving Strategies*. Disponível em: <https://www.terc.edu/edge/wp-content/uploads/sites/30/2021/03/mathlearning-1.pdf>.
