# Architecture Document: School Cheating Simulator

## 1. Overview

This document outlines the technical structure, code organization, and system design for the School Cheating Simulator game.

## 2. Technology Stack

**Engine/Framework**: [To be determined - e.g., Godot, Unity, custom with Pygame, etc.]
**Language**: [Primary development language]
**Build System**: [Compiler/package manager]
**Version Control**: Git (GitHub)

## 3. Directory Structure

```
Game-making/
├── README.md                  # Project overview
├── docs/
│   ├── GAME_DESIGN.md        # Game design document
│   ├── ARCHITECTURE.md       # This file
│   └── TECHNICAL_SPECS.md    # Implementation details
├── src/                      # Source code
│   ├── main.py / main.gd     # Entry point
│   ├── game/
│   │   ├── game_manager.py   # Main game controller
│   │   ├── player.py         # Player class
│   │   ├── level.py          # Level/world representation
│   │   └── constants.py      # Game constants
│   ├── npc/
│   │   ├── npc_base.py       # Base NPC class
│   │   ├── teacher.py        # Teacher NPC
│   │   ├── staff.py          # Cafeteria/Cleaning staff
│   │   └── principal.py      # Principal NPC
│   ├── task/
│   │   ├── task_base.py      # Base task class
│   │   ├── task_manager.py   # Task assignment & tracking
│   │   └── task_types.py     # Different task types
│   ├── items/
│   │   ├── inventory.py      # Player inventory system
│   │   ├── item_base.py      # Base item class
│   │   └── items.py          # Specific item definitions
│   ├── systems/
│   │   ├── time_system.py    # Day/time management
│   │   ├── detection.py      # Detection & consequences
│   │   ├── stealth.py        # Stealth mechanics
│   │   └── relationships.py  # NPC relationships
│   ├── ui/
│   │   ├── hud.py            # Head-up display
│   │   ├── menus.py          # Menu screens
│   │   └── dialogs.py        # Dialogue boxes
│   └── utils/
│       ├── config.py         # Configuration management
│       └── helpers.py        # Utility functions
├── assets/                   # Art, audio, animations
│   ├── sprites/
│   ├── backgrounds/
│   ├── audio/
│   │   ├── music/
│   │   └── sfx/
│   └── animations/
├── data/                     # Game data (JSON/YAML configs)
│   ├── npcs.json            # NPC definitions
│   ├── tasks.json           # Task definitions
│   ├── items.json           # Item definitions
│   └── locations.json       # Map/location definitions
├── tests/                    # Unit tests
│   ├── test_player.py
│   ├── test_tasks.py
│   └── test_detection.py
├── requirements.txt          # Python dependencies (if applicable)
├── .gitignore
└── CONTRIBUTING.md           # Development guidelines
```

## 4. Core Systems

### 4.1 Game Manager
- **Responsibility**: Orchestrate all game systems
- **Key Methods**:
  - `update()`: Main game loop
  - `handle_input()`: Process player input
  - `save_game()` / `load_game()`: Persistence
- **State**: Current game state (playing, paused, game over, etc.)

### 4.2 Player System
- **Class**: `Player`
- **Attributes**:
  - Position (x, y)
  - Inventory (items, coins)
  - Suspicion level
  - Detention count
  - Current task
- **Methods**:
  - `move(direction)`
  - `interact_with_npc(npc)`
  - `take_item(item)`
  - `complete_task(task)`

### 4.3 NPC System
- **Base Class**: `NPC`
- **Subclasses**:
  - `Teacher(NPC)`
  - `Staff(NPC)`
  - `Principal(NPC)`
- **Shared Attributes**:
  - Position, schedule, tasks offered
  - Relationship with player
  - Detection range
- **Key Methods**:
  - `offer_task()`
  - `detect_player()`
  - `execute_task_reward()`

### 4.4 Task System
- **Base Class**: `Task`
- **Task Types**:
  - `TeacherTask`
  - `StaffTask`
  - `PrincipalQuest`
- **Attributes**:
  - Task ID, description, difficulty
  - Reward (coins, keys, answers)
  - Completion status
  - Time limit (optional)
- **Manager**: `TaskManager` tracks active/completed tasks

### 4.5 Inventory System
- **Class**: `Inventory`
- **Tracking**:
  - Items (cheat sheets, keys, tools)
  - Coins
  - Carrying capacity
- **Methods**:
  - `add_item()`, `remove_item()`
  - `get_item_count()`
  - `is_full()`

### 4.6 Detection System
- **Class**: `Detection`
- **Mechanics**:
  - Calculate NPC line-of-sight
  - Track player suspicion level
  - Trigger consequences when caught
- **Methods**:
  - `is_player_visible(player, npc)`
  - `increase_suspicion()`
  - `trigger_detection(player, npc)`

### 4.7 Time System
- **Class**: `TimeSystem`
- **Management**:
  - Track current time (hour, minute)
  - Manage day progression
  - Trigger time-based events
- **Methods**:
  - `advance_time()`
  - `get_current_time()`
  - `is_time_for(event)`

## 5. Data Flow

### Typical Action Flow
1. **Input**: Player presses direction key
2. **Movement**: `Player.move()` updates position
3. **Collision**: Check against walls/obstacles
4. **Detection**: `Detection.is_player_visible()` for nearby NPCs
5. **Consequence**: If caught, trigger `trigger_detection()`
6. **UI Update**: Render player, NPCs, UI elements

### Task Completion Flow
1. **Player Interaction**: `interact_with_npc(npc)`
2. **Task Offered**: NPC offers available task
3. **Player Accept**: Task added to active tasks
4. **Completion**: Player completes objectives
5. **Reward**: Inventory updated, relationship increases
6. **UI Feedback**: Display reward notification

## 6. Code Standards

### Naming Conventions
- **Classes**: PascalCase (e.g., `TeacherTask`)
- **Functions/Methods**: snake_case (e.g., `offer_task`)
- **Constants**: UPPER_SNAKE_CASE (e.g., `MAX_CARRY_CAPACITY`)
- **Private Methods**: Leading underscore (e.g., `_calculate_suspicion`)

### Documentation
- **Classes**: Docstring with purpose
- **Methods**: Document parameters, return values
- **Comments**: Explain complex logic

### Testing
- Unit tests for core systems
- Integration tests for game flow
- Playtest frequently

## 7. Asset Organization

### Sprites
- `sprites/player/` - Player animations
- `sprites/npcs/` - NPC character sprites
- `sprites/items/` - Item icons/visuals
- `sprites/environment/` - Background elements, furniture

### Audio
- `audio/music/` - Background tracks
- `audio/sfx/` - Sound effects (detection, footsteps, etc.)

## 8. Configuration Management

- Use JSON/YAML for game data (NPCs, tasks, items, locations)
- Load configs at startup
- Support hot-reloading for development
- Example: `data/npcs.json` defines all NPC properties

## 9. Persistence (Save/Load)

- **Save Data**: Player position, inventory, completed tasks, time
- **Format**: JSON or binary
- **Location**: `user://` or platform-specific save directory

## 10. Future Scalability

- **Modding**: Script-based tasks/NPCs via Lua/Python
- **Multiplayer**: Network sync (optional)
- **Procedural Generation**: Dynamic task/NPC generation
- **Localization**: Multi-language support
