<<<<<<< HEAD
# Game-WreakAge-2022
2D desktop platform game (Windows)
=======
# WreakAGE

**[Português](#português) | [English](#english)**

---

# Português

## Sobre o projeto

WreakAGE é um jogo de plataforma 2D que desenvolvi entre 2022 e 2023, durante meus estudos no ensino técnico. Este foi um projeto de aprendizado, no qual pude colocar em prática conceitos de programação, lógica de jogos e desenvolvimento utilizando a Godot Engine.

O projeto foi uma oportunidade de experimentar a criação de personagens, fases, inimigos, obstáculos, interface e diferentes mecânicas de gameplay. Neste repositório, compartilho o resultado desse período de estudos como parte da minha trajetória de aprendizado em desenvolvimento de software e jogos.

## Demonstração e execução

Para testar a versão já compilada do jogo no Windows, **baixe somente a pasta `WreakAge/`** e execute o arquivo:

```text
WreakAge/
└── WreakAGE.exe
```

Não é necessário abrir o projeto pela Godot para experimentar essa versão compilada.

## Funcionalidades

Durante o desenvolvimento, trabalhei em funcionalidades como:

- Menu inicial.
- Movimentação lateral e salto do personagem.
- Animações para diferentes estados do personagem.
- Sistema de vidas, dano e invencibilidade temporária.
- Inimigos e chefe.
- Itens coletáveis e pontuação.
- Armadilhas, obstáculos e plataformas.
- Quatro fases principais e uma fase de chefe.
- HUD para apresentar informações do jogador.
- Telas de derrota e vitória.
- Músicas e efeitos sonoros.
- Transições entre fases.

## Tecnologias e ferramentas

| Tecnologia / recurso | Utilização |
|---|---|
| Godot Engine 3.x | Engine utilizada no desenvolvimento |
| GDScript | Linguagem de programação dos scripts |
| Cenas `.tscn` | Organização de personagens, fases, interface e objetos |
| Recursos `.tres` | Configurações e recursos reutilizáveis |
| Sprites 2D | Personagens, cenários, itens e inimigos |
| Áudio | Músicas e efeitos sonoros |

O projeto utiliza APIs características do Godot 3, como `KinematicBody2D`, `yield`, `Tween.interpolate_property()` e `PackedScene.instance()`.

## Controles

| Ação | Teclas |
|---|---|
| Mover para a esquerda | `A` ou `←` |
| Mover para a direita | `D` ou `→` |
| Pular | `Espaço`, `W` ou `↑` |

## Estrutura do projeto

```text
WreakAge/
├── AUDIO/                  # Músicas e efeitos sonoros
├── cenas/                  # Cenas do jogo
├── SCRIPTS/                # Scripts em GDScript
├── SPRITES/                # Recursos gráficos
├── lava/                   # Recursos visuais de lava
├── project.godot           # Configuração do projeto
├── export_presets.cfg      # Configurações de exportação
└── WreakAGE.exe            # Versão compilada para Windows
```

## O que pratiquei

Com este projeto, pude praticar e desenvolver conhecimentos em:

- Lógica de programação aplicada a jogos.
- Programação com GDScript.
- Organização de cenas e nós na Godot.
- Movimentação de personagens e aplicação de gravidade.
- Detecção de colisões e áreas de interação.
- Comunicação entre nós e utilização de sinais.
- Controle de animações.
- Implementação de mecânicas de jogo.
- Criação e organização de fases.
- Desenvolvimento de HUD e telas de interface.
- Integração de áudio.
- Exportação de um jogo para Windows.

## Contexto acadêmico

Desenvolvi WreakAGE como um projeto de aprendizado durante o ensino técnico, entre 2022 e 2023. O objetivo principal foi estudar e experimentar o desenvolvimento de jogos 2D, aplicando na prática os conhecimentos que estava adquirindo.

Compartilho este projeto como registro dessa etapa da minha formação e da minha evolução na área de desenvolvimento.

---

# English

## About the project

WreakAGE is a 2D platform game I developed between 2022 and 2023 while studying in a technical education program. This was a learning project where I put programming, game logic, and game development concepts into practice using the Godot Engine.

It gave me the opportunity to experiment with creating characters, levels, enemies, obstacles, user interfaces, and different gameplay mechanics. I am sharing this repository as part of my learning journey in software and game development.

## Demo and how to run

To try the already compiled version of the game on Windows, **download only the `WreakAge/` folder** and run:

```text
WreakAge/
└── WreakAGE.exe
```

You do not need to open the project in Godot to try this compiled version.

## Features

During development, I worked on features such as:

- Main menu.
- Character movement and jumping.
- Character animations for different states.
- Health, damage, and temporary invincibility systems.
- Enemies and a boss fight.
- Collectible items and scoring.
- Traps, obstacles, and platforms.
- Four main levels and one boss level.
- HUD displaying player information.
- Game over and victory screens.
- Background music and sound effects.
- Level transitions.

## Technologies and tools

| Technology / resource | Usage |
|---|---|
| Godot Engine 3.x | Game engine used for development |
| GDScript | Scripting language |
| `.tscn` scenes | Organization of characters, levels, UI, and objects |
| `.tres` resources | Reusable resources and configurations |
| 2D sprites | Characters, environments, items, and enemies |
| Audio | Music and sound effects |

The project uses APIs commonly associated with Godot 3, such as `KinematicBody2D`, `yield`, `Tween.interpolate_property()`, and `PackedScene.instance()`.

## Controls

| Action | Keys |
|---|---|
| Move left | `A` or `←` |
| Move right | `D` or `→` |
| Jump | `Space`, `W`, or `↑` |

## Project structure

```text
WreakAge/
├── AUDIO/                  # Music and sound effects
├── cenas/                  # Game scenes
├── SCRIPTS/                # GDScript files
├── SPRITES/                # Visual assets
├── lava/                   # Lava visual assets
├── project.godot           # Project configuration
├── export_presets.cfg      # Export settings
└── WreakAGE.exe            # Compiled Windows version
```

## What I learned

Through this project, I had the opportunity to practice and improve my knowledge of:

- Programming logic applied to games.
- GDScript programming.
- Scene and node organization in Godot.
- Character movement and gravity.
- Collision detection and interaction areas.
- Node communication and signals.
- Animation control.
- Gameplay mechanics implementation.
- Level creation and organization.
- HUD and user interface development.
- Audio integration.
- Exporting a game for Windows.

## Academic background

I developed WreakAGE as a learning project during my technical studies, between 2022 and 2023. My main goal was to study and experiment with 2D game development while applying the knowledge I was acquiring.

I am sharing this project as a record of that stage of my education and my growth as a developer.
>>>>>>> fc67997 (first commit)
