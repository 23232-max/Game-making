# School Cheating Simulator - Complete Project Guide for Godot

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Quick Start](#quick-start)
3. [Game Design Document](#game-design-document)
4. [Architecture Guide](#architecture-guide)
5. [Technical Specifications](#technical-specifications)
6. [Contributing Guidelines](#contributing-guidelines)

---

# Project Overview

## What This Is

A strategic stealth game built in **Godot** where players navigate a school environment, complete tasks for various NPCs, and acquire cheat sheets while avoiding detention. In this game, you play as a student trying to get answers for upcoming tests and exams through various methods while avoiding getting caught by school staff.

### Core Gameplay Loop
- **Earn**: Complete tasks for teachers, cafeteria staff, and the principal
- **Acquire**: Steal cheat sheets from classrooms or unlock them with keys
- **Avoid**: Stay hidden from detection or face detention
- **Progress**: Gather all necessary cheat sheets before exam day

---

# Quick Start

## Prerequisites

- **Godot Engine**: 4.x or later (download from [godotengine.org](https://godotengine.org))
- **GDScript**: Built into Godot (no additional setup needed)
- **Git**: For version control

## Initial Setup

```bash
# Clone the repository
git clone https://github.com/23232-max/Game-making.git
cd Game-making

# Create a new Godot project
# 1. Open Godot Engine
# 2. Click "New Project"
# 3. Set project path to the cloned directory
# 4. Choose "Godot 4.x" and click "Create & Edit"

# Alternative: Use command line
godot --path . --new-window
```

## Project Structure

```
Game-making/
├── README.md                      # Project overview
├── docs/
│   ├── GAME_DESIGN.md            # Game design document
│   ├── ARCHITECTURE.md           # Technical structure
│   ├── TECHNICAL_SPECS.md        # Implementation details
│   └── COMPLETE_PROJECT_GUIDE.md # This file
├── src/                          # Source code (GDScript)
│   ├── main.gd                   # Entry point / Main scene
│   ├── game/
│   │   ├── game_manager.gd       # Main game controller
│   │   ├── player.gd             # Player class
│   │   ├── level.gd              # Level/world representation
│   │   └── constants.gd          # Game constants
│   ├── npc/
│   │   ├── npc_base.gd           # Base NPC class
│   │   ├── teacher.gd            # Teacher NPC
│   │   ├── staff.gd              # Cafeteria/Cleaning staff
│   │   └── principal.gd          # Principal NPC
│   ├── task/
│   │   ├── task_base.gd          # Base task class
│   │   ├── task_manager.gd       # Task assignment & tracking
│   │   └── task_types.gd         # Different task types
│   ├── items/
│   │   ├── inventory.gd          # Player inventory system
│   │   ├── item_base.gd          # Base item class
│   │   └── items.gd              # Specific item definitions
│   ├── systems/
│   │   ├── time_system.gd        # Day/time management
│   │   ├── detection.gd          # Detection & consequences
│   │   ├── stealth.gd            # Stealth mechanics
│   │   └── relationships.gd      # NPC relationships
│   ├── ui/
│   │   ├── hud.gd                # Head-up display
│   │   ├── menus.gd              # Menu screens
│   │   └── dialogs.gd            # Dialogue boxes
│   └── utils/
│       ├── config.gd             # Configuration management
│       └── helpers.gd            # Utility functions
├── assets/                       # Art, audio, animations
│   ├── sprites/
│   │   ├── player/               # Player animations
│   │   ├── npcs/                 # NPC character sprites
│   │   ├── items/                # Item icons/visuals
│   │   └── environment/          # Background elements
│   ├── audio/
│   │   ├── music/                # Background tracks
│   │   └── sfx/                  # Sound effects
│   └── animations/               # Animation files
├── data/                         # Game data (JSON configs)
│   ├── npcs.json                 # NPC definitions
│   ├── tasks.json                # Task definitions
│   ├── items.json                # Item definitions
│   └── locations.json            # Map/location definitions
├── scenes/                       # Godot scene files (.tscn)
│   ├── main.tscn                 # Main game scene
│   ├── menus/                    # Menu scenes
│   ├── game/                     # Game level scenes
│   └── ui/                       # UI scenes
├── tests/                        # Unit tests
│   ├── test_player.gd
│   ├── test_tasks.gd
│   └── test_detection.gd
├── project.godot                 # Godot project configuration
├── .gitignore                    # Git ignore file
└── CONTRIBUTING.md               # Development guidelines
```

---

# Game Design Document

## 1. Core Concept

A turn-based or real-time stealth/task management game set in a school where the player must:
- Acquire cheat sheets for multiple classes
- Complete various tasks to earn coins, answers, or access keys
- Avoid detection by school staff
- Manage risk and reward through strategic planning

## 2. Game World

### Setting
- **Location**: A school with multiple areas (classrooms, hallways, cafeteria, principal's office, etc.)
- **Time Frame**: Single school day or multiple days (depending on scope)
- **NPCs**: Teachers, cafeteria staff, cleaning staff, principal, other students

### School Areas (Expandable)
- **Classrooms** (7 total for different subjects)
- **Hallways** (connecting areas)
- **Cafeteria** (task source)
- **Janitor's Closet / Storage Areas** (task source, item hiding)
- **Principal's Office** (quest hub)
- **Teacher's Lounge** (restricted)
- **School Courtyard** (outdoor area)
- **Library** (cheat sheet location)

## 3. Core Mechanics

### 3.1 Task System

#### Teacher Tasks
- **Availability**: Various teachers offer small chores
- **Rewards**: 
  - Coins (currency)
  - Random answers for their class
  - Low difficulty
- **Examples**:
  - Pick up rubbish in classroom
  - Organize books on shelf
  - Clean whiteboard
  - Fetch items from storage

#### Cafeteria/Cleaning Staff Tasks
- **Availability**: Harder tasks from support staff
- **Rewards**:
  - Keys to unlock specific class cheat sheets
  - Coins
  - Higher difficulty
  - May require more time or stealth
- **Examples**:
  - Clean entire cafeteria during break
  - Take inventory in storage room
  - Organize cleaning supplies
  - Deep clean a bathroom

#### Principal's Quests
- **Availability**: Special high-reward missions
- **Reward Types**:
  - Retrieve outside items (off-campus runs)
  - Investigate teacher misconduct (risk of exposure if caught)
  - Significant coins or special items
  - Higher difficulty and risk
- **Examples**:
  - Get specific item from town
  - Gather evidence about teacher's illegal activity
  - Deliver confidential message

### 3.2 Cheat Sheet Acquisition

**Methods**:
1. **Steal from Classrooms**: Sneak into classrooms and take sheets (high risk)
2. **Teacher Reward**: Complete teacher tasks to receive random answers
3. **Key Unlock**: Use keys from staff tasks to access locked areas with cheat sheets
4. **Principal Reward**: Complete special quests

**Classes Requiring Cheat Sheets** (7 classes):
- Mathematics
- English Literature
- History
- Science
- Languages (Spanish or French)
- Social Studies
- Art/Electives

### 3.3 Detection & Consequences

**Detection System**:
- **Line of Sight**: NPCs can see the player within a certain range
- **Suspicion Meter**: Repeated suspicious behavior increases risk
- **Caught**: If spotted stealing or trespassing, player faces detention

**Consequences of Getting Caught**:
- **Detention**: Time penalty (lose time to study/complete tasks)
- **Confiscation**: Lose cheat sheets or items
- **Reduced Access**: Some NPCs may refuse future tasks
- **Game Over** (optional): Multiple detentions lead to expulsion

### 3.4 Currency & Resources

**Coins**:
- Earned from teacher/staff tasks
- Spent on bribing or acquiring items
- Limited availability

**Keys**:
- Earned from cafeteria/cleaning staff
- Unlock specific classroom doors or cabinets
- Multiple keys needed for different classes
- Non-transferable (specific to each class)

**Cheat Sheets**:
- Goal items
- Needed to pass tests (earn points)
- Can be stolen, earned, or unlocked
- Takes up inventory space

## 4. Characters & NPCs

### Teachers
- **Personality**: Helpful but busy
- **Tasks**: Simple chores (easy difficulty)
- **Rewards**: Coins (5-10), random answers
- **Detection**: Will report if you steal from their classroom
- **Schedule**: Present during class, office hours, lunch duty
- **Relationship**: Can build trust to unlock better rewards

### Cafeteria Staff
- **Personality**: Stern, organized
- **Tasks**: Complex cleaning/organizing (medium-hard difficulty)
- **Rewards**: Keys (1-2 per task), coins (15-25)
- **Detection**: Strict about unauthorized areas
- **Schedule**: During meal times and after school
- **Relationship**: Important for accessing restricted areas

### Cleaning Staff
- **Personality**: Observant, thorough
- **Tasks**: Deep cleaning, maintenance (medium-hard difficulty)
- **Rewards**: Keys (1 per task), coins (20-30)
- **Detection**: Roam multiple areas frequently
- **Schedule**: Before school, after school, between classes
- **Relationship**: Guard storage areas and restricted zones

### Principal
- **Personality**: Mysterious, demanding
- **Tasks**: Special quests (hard difficulty)
- **Rewards**: Large coin amounts (50-100), unique items, access keys
- **Detection**: Can expel player if caught too many times
- **Schedule**: Office during business hours
- **Relationship**: Can become ally or enemy based on actions

### Other Students
- **Role**: Can warn you of approaching staff, or distract them
- **Interaction**: May require coins/favors
- **Randomness**: Vary their presence and helpfulness
- **Usefulness**: Create diversions, provide information

## 5. Player Progression

### Objectives
1. **Early Game**: Complete easy teacher tasks, gather initial coins
2. **Mid Game**: Unlock staff tasks, acquire first keys, steal basic cheat sheets
3. **Late Game**: Complete principal quests, acquire all cheat sheets, avoid detection
4. **Win Condition**: Acquire all necessary cheat sheets before exams

### Failure Conditions
1. Get caught multiple times (detention count reaches limit)
2. Fail to acquire enough cheat sheets by exam day
3. Principal expulsion (too many detentions)

### Progression Gates
- **Teacher Tasks**: Always available
- **Staff Tasks**: Unlock after completing 3 teacher tasks
- **Principal Quests**: Unlock after completing 5 staff tasks
- **All Cheat Sheets**: Combine stealing + task rewards

## 6. Systems & Mechanics

### 6.1 Time System
- **Day Structure**: Morning → Classes → Lunch → Afternoon → After School → Night
- **Time Passes**: With each action or location change
- **Event Timing**: Some tasks/NPCs only available at certain times
- **Day Limit**: Must complete objectives within school day

### 6.2 Stealth System
- **Visibility**: Stay out of line of sight
- **Noise**: Avoid making unnecessary sounds (running vs. walking)
- **Suspicion**: Repeated rule-breaking increases detection risk
- **Distraction**: Use other students or events to divert attention

### 6.3 Inventory System
- **Carry Limit**: 10 items (can be upgraded)
- **Item Types**: Cheat sheets, coins, keys, tools, evidence
- **Storage**: Can hide items in lockers or safe spots
- **Drop Items**: Leave items to pick up later

### 6.4 Relationship System (Optional)
- **Trust**: Complete tasks to build trust with NPCs
- **Reputation**: Getting caught damages reputation
- **Unlock**: Higher trust unlocks better tasks/rewards
- **Betrayal**: Breaking trust has consequences

## 7. Win Conditions

**Victory**: 
- Acquire all cheat sheets for required classes (7 total)
- Successfully pass all exams (or accumulate enough answers)
- Avoid too many detentions (< 3)
- Complete the game day without expulsion

**Scoring** (Optional):
- Coins collected
- Tasks completed
- Speed (time taken)
- Cheat sheets stolen vs. earned
- Detention count (lower is better)

## 8. Future Features (Nice-to-Haves)

- Multiple difficulty levels (Easy, Normal, Hard)
- Procedural task generation
- NPC schedules that vary day-to-day
- Dialogue system with branching paths
- Mini-games for specific tasks
- Leaderboard (speed runs, coins earned, etc.)
- New Game Plus with harder content
- Mod support (custom NPCs, tasks)
- Multiple endings based on choices

## 9. Art & Audio Direction

### Visual Style
- **2D or 3D**: Recommend 2D pixel art or top-down isometric
- **Aesthetic**: Retro school setting with humorous tone
- **UI Clarity**: Clear visual indicators for detection/suspicion
- **Color Coding**: Different NPCs and areas easily distinguishable

### Audio
- **Background Music**: Different tracks for different locations (classroom, cafeteria, hallway)
- **Alert Sound**: Warning when near-detection
- **Footstep Audio**: Feedback for stealth (quieter when crouching)
- **Reward Sound**: Positive feedback for task completion
- **Voice Acting** (Optional): NPC dialogue and quips

## 10. Target Audience

- **Casual Gamers**: Easy to pick up
- **Puzzle/Stealth Enthusiasts**: Strategic gameplay
- **Students** (Ages 13+): Humorous school setting
- **Age Rating**: T for Teen (mild themes, no graphic content)

---

# Architecture Guide

## 1. Overview

This section outlines the technical structure, code organization, and system design for the School Cheating Simulator game using **Godot Engine** and **GDScript**.

## 2. Technology Stack

- **Engine**: Godot Engine 4.x
- **Language**: GDScript (built-in)
- **Build System**: Godot's built-in export system
- **Version Control**: Git (GitHub)
- **Data Format**: JSON for configs, TSCN for scenes
- **Audio Format**: OGG/MP3
- **Graphics Format**: PNG/SVG

## 3. Core Systems (Godot-Specific)

### 3.1 Game Manager (Main Game Loop)

**File**: `src/game/game_manager.gd`

```gdscript
extends Node

var player: Player
var task_manager: TaskManager
var time_system: TimeSystem
var detection_system: Detection
var inventory: Inventory
var npc_manager: Node  # Container for all NPCs

signal game_state_changed
signal player_caught
signal task_completed

func _ready():
    # Initialize all systems
    player = get_node("Player")
    task_manager = TaskManager.new()
    time_system = TimeSystem.new()
    detection_system = Detection.new()
    inventory = Inventory.new()

func _process(delta):
    # Main game loop
    time_system.update(delta)
    detection_system.check_player_visibility(player)
    update_ui()

func save_game():
    # Save current game state
    pass

func load_game():
    # Load saved game state
    pass
```

### 3.2 Player Class

**File**: `src/game/player.gd`

```gdscript
extends CharacterBody2D

var inventory: Inventory
var current_task: Task
var suspicion_level: int = 0
var detention_count: int = 0
var coins: int = 0

@export var speed = 200
@export var detection_range = 300

func _ready():
    inventory = Inventory.new()

func _process(delta):
    handle_input()
    move_and_slide()

func handle_input():
    var input_dir = Vector2.ZERO
    input_dir.x = Input.get_axis("ui_left", "ui_right")
    input_dir.y = Input.get_axis("ui_up", "ui_down")
    velocity = input_dir.normalized() * speed

func interact_with_npc(npc: NPC):
    # Initiate dialogue/task offer with NPC
    pass

func take_item(item: Item):
    inventory.add_item(item)

func complete_task(task: Task):
    # Apply task rewards
    pass

func add_coins(amount: int):
    coins += amount

func get_caught():
    detention_count += 1
    suspicion_level = 0
    # Teleport to detention area
    pass
```

### 3.3 NPC System (Base Class)

**File**: `src/npc/npc_base.gd`

```gdscript
extends CharacterBody2D

class_name NPC

var npc_name: String
var npc_type: String  # "teacher", "staff", "principal"
var available_tasks: Array[Task] = []
var schedule: Dictionary  # Time-based schedule
var detection_range: float = 300
var suspicion_threshold: int = 100
var relationship: int = 0  # With player (-100 to 100)

func _ready():
    load_tasks()

func offer_task() -> Task:
    if available_tasks.size() > 0:
        return available_tasks[randi() % available_tasks.size()]
    return null

func detect_player(player: Node2D) -> bool:
    var distance = global_position.distance_to(player.global_position)
    return distance < detection_range

func execute_task_reward(player: Player, task: Task):
    # Give player rewards
    pass

func is_available(current_time: int) -> bool:
    # Check if NPC is available at current time
    pass

func load_tasks():
    # Load tasks from data file
    pass
```

### 3.4 Task System

**File**: `src/task/task_base.gd`

```gdscript
extends Node

class_name Task

var task_id: String
var description: String
var task_type: String  # "teacher", "staff", "principal"
var difficulty: int  # 1-5
var reward_coins: int
var reward_keys: int
var reward_answers: Array[String]
var completion_status: bool = false
var time_limit: int = -1  # -1 = no limit

func is_completed() -> bool:
    return completion_status

func mark_complete():
    completion_status = true

func get_reward() -> Dictionary:
    return {
        "coins": reward_coins,
        "keys": reward_keys,
        "answers": reward_answers
    }
```

**File**: `src/task/task_manager.gd`

```gdscript
extends Node

class_name TaskManager

var active_tasks: Array[Task] = []
var completed_tasks: Array[Task] = []

func add_task(task: Task):
    active_tasks.append(task)

func complete_task(task: Task):
    if task in active_tasks:
        active_tasks.erase(task)
        completed_tasks.append(task)
        task.mark_complete()

func get_active_tasks() -> Array[Task]:
    return active_tasks

func get_completed_tasks() -> Array[Task]:
    return completed_tasks
```

### 3.5 Inventory System

**File**: `src/items/inventory.gd`

```gdscript
extends Node

class_name Inventory

var items: Array[Item] = []
var coins: int = 0
var max_capacity: int = 10

signal inventory_changed

func add_item(item: Item) -> bool:
    if items.size() < max_capacity:
        items.append(item)
        inventory_changed.emit()
        return true
    return false

func remove_item(item: Item):
    items.erase(item)
    inventory_changed.emit()

func add_coins(amount: int):
    coins += amount
    inventory_changed.emit()

func is_full() -> bool:
    return items.size() >= max_capacity

func get_item_count() -> int:
    return items.size()

func has_key_for_class(class_name: String) -> bool:
    for item in items:
        if item is Key and item.class_name == class_name:
            return true
    return false
```

### 3.6 Detection System

**File**: `src/systems/detection.gd`

```gdscript
extends Node

class_name Detection

signal player_detected

func is_player_visible(player: Node2D, npc: NPC) -> bool:
    var distance = npc.global_position.distance_to(player.global_position)
    if distance < npc.detection_range:
        # Check line of sight
        var space_state = player.get_world_2d().direct_space_state
        var query = PhysicsRayQueryParameters2D.create(npc.global_position, player.global_position)
        var result = space_state.intersect_ray(query)
        return result == null or result.collider == player
    return false

func increase_suspicion(npc: NPC, amount: int = 10):
    npc.suspicion_level += amount
    if npc.suspicion_level >= npc.suspicion_threshold:
        trigger_detection(npc)

func trigger_detection(npc: NPC):
    player_detected.emit()
    # Handle consequences
    pass
```

### 3.7 Time System

**File**: `src/systems/time_system.gd`

```gdscript
extends Node

class_name TimeSystem

var current_time: int = 0  # 0-1440 (minutes in a day)
var current_day: int = 1
var time_scale: float = 1.0  # Speed up/slow down time

# Time constants
const TIME_MORNING = 480      # 8:00 AM
const TIME_LUNCH = 720        # 12:00 PM
const TIME_AFTERNOON = 960    # 4:00 PM
const TIME_END = 1440         # 11:59 PM

signal time_changed
signal day_changed
signal time_period_changed

func _process(delta):
    advance_time(delta * time_scale)

func advance_time(minutes: float):
    current_time += int(minutes)
    time_changed.emit()
    
    if current_time >= TIME_END:
        end_day()

func get_current_time() -> String:
    var hours = current_time / 60
    var minutes = current_time % 60
    return "%02d:%02d" % [hours, minutes]

func is_time_for(event_time: int) -> bool:
    return current_time >= event_time

func end_day():
    current_day += 1
    current_time = 0
    day_changed.emit()
```

## 4. Data Structure (JSON)

### npcs.json
```json
{
  "npcs": [
    {
      "id": "teacher_001",
      "name": "Mr. Smith",
      "type": "teacher",
      "subject": "Mathematics",
      "position": {"x": 500, "y": 300},
      "tasks": ["pick_up_trash", "organize_books"],
      "schedule": {
        "morning": "classroom",
        "lunch": "lounge",
        "afternoon": "classroom"
      }
    }
  ]
}
```

### tasks.json
```json
{
  "tasks": [
    {
      "id": "pick_up_trash",
      "name": "Pick up trash",
      "description": "Clean up trash in the classroom",
      "type": "teacher",
      "difficulty": 1,
      "reward_coins": 5,
      "reward_keys": 0,
      "time_limit": 300
    }
  ]
}
```

### items.json
```json
{
  "items": [
    {
      "id": "cheat_sheet_math",
      "name": "Math Cheat Sheet",
      "type": "cheat_sheet",
      "class": "Mathematics",
      "weight": 1
    },
    {
      "id": "key_math",
      "name": "Mathematics Classroom Key",
      "type": "key",
      "class": "Mathematics"
    }
  ]
}
```

## 5. Scene Structure (Godot TSCN)

### Main.tscn Hierarchy
```
Main (Node2D)
├── GameManager (Node)
├── Level (Node2D)
│   ├── TileMap (TileMap)
│   ├── Obstacles (Node2D)
│   └── Interactables (Node2D)
├��─ Player (CharacterBody2D)
├── NPCs (Node2D)
│   ├── Teacher1 (NPC)
│   ├── Staff1 (NPC)
│   └── Principal (NPC)
├── UI (CanvasLayer)
│   ├── HUD (Control)
│   ├── InventoryUI (Control)
│   └── DialogueBox (Control)
└── Audio (Node)
    ├── MusicPlayer (AudioStreamPlayer)
    └── SFXPlayer (AudioStreamPlayer2D)
```

## 6. Code Standards (GDScript)

### Naming Conventions
```gdscript
# Classes: PascalCase
class Player:
    pass

# Functions/Variables: snake_case
func get_player_position():
    pass

var player_name = "Hero"

# Constants: UPPER_SNAKE_CASE
const MAX_CAPACITY = 10
const DETECTION_RANGE = 300

# Private: Leading underscore
func _calculate_suspicion():
    pass
```

### Documentation
```gdscript
## Brief description of class
class_name Player
extends CharacterBody2D

## Move player in given direction
## [param direction] The direction vector
## [return] New position after movement
func move(direction: Vector2) -> Vector2:
    position += direction * speed
    return position
```

### GDScript Best Practices
- Use `@export` for inspector-editable variables
- Use `signal` for events
- Use `@onready` for node references
- Group related variables with comments
- Use type hints (`: Type`)

## 7. Testing in Godot

**File**: `tests/test_player.gd`

```gdscript
extends GutTest

func test_player_movement():
    var player = Player.new()
    player.position = Vector2(0, 0)
    player.move(Vector2(1, 0))
    assert_eq(player.position.x, player.speed)

func test_inventory_add():
    var inventory = Inventory.new()
    var item = Item.new()
    assert_true(inventory.add_item(item))
    assert_eq(inventory.get_item_count(), 1)
```

Use **GUT** (Godot Unit Test) framework for testing.

## 8. Asset Organization (Godot)

```
assets/
├── sprites/
│   ├── player.png (sprite sheet)
│   ├── npcs/
│   │   ├── teacher.png
│   │   ├── staff.png
│   │   └── principal.png
│   ├── items/
│   │   ├── cheat_sheet.png
│   │   └── key.png
│   └── environment/
│       ├── classroom.png
│       ├── hallway.png
│       └── cafeteria.png
├── audio/
│   ├── music/
│   │   ├── classroom_ambient.ogg
│   │   └── cafeteria_ambient.ogg
│   └── sfx/
│       ├── detection_alert.wav
│       ├── footstep.wav
│       └── reward.wav
└── animations/
    ├── player_walk.tres
    ├── npc_patrol.tres
    └── ui_popup.tres
```

## 9. Build & Export

### Desktop (Windows/Mac/Linux)
```bash
# From command line
godot --export-debug "Windows Desktop" build/game.exe
godot --export-debug "macOS" build/game.dmg
godot --export-debug "Linux/X11" build/game
```

### Web
```bash
# Export to HTML5
godot --export-release "HTML5" build/index.html
```

### Mobile
```bash
# Android
godot --export-debug "Android" build/game.apk

# iOS (requires Xcode)
godot --export-debug "iOS" build/game.ipa
```

## 10. Performance Optimization

- **2D Rendering**: Use culling for off-screen objects
- **Physics**: Use static bodies for non-moving obstacles
- **Audio**: Load audio into memory, use streaming for music
- **Scripts**: Avoid expensive calculations every frame
- **Profiling**: Use Godot's built-in profiler to identify bottlenecks

---

# Technical Specifications

## 1. Development Setup

### Prerequisites
- **Godot Engine**: 4.x or later
- **Git**: For version control
- **Text Editor**: VSCode, Sublime, or IDE of choice
- **Operating System**: Windows, macOS, or Linux

### Installation & Setup

```bash
# Step 1: Download Godot
# Visit https://godotengine.org/download

# Step 2: Clone repository
git clone https://github.com/23232-max/Game-making.git
cd Game-making

# Step 3: Open in Godot
# - Launch Godot Engine
# - Click "New Project"
# - Select project folder (Game-making directory)
# - Choose Godot 4.x
# - Click "Create & Edit"

# Step 4: Run the game
# In Godot Editor, press F5 or click Play button
```

## 2. Game Performance Targets

- **Frame Rate**: 60 FPS (target), 30 FPS minimum
- **Load Time**: < 5 seconds for game startup
- **Scene Load**: < 2 seconds per scene transition
- **Save/Load**: < 1 second for save files
- **Memory Usage**: < 500MB during gameplay
- **File Size**: < 100MB total (with assets)

## 3. Platform Targets

### Primary
- **Windows** (7, 10, 11)
- **macOS** (10.13+)
- **Linux** (Ubuntu 18.04+)

### Secondary (Optional)
- **Web** (HTML5 via WebGL)
- **Android** (6.0+)
- **iOS** (12.0+)

## 4. Testing Strategy

### Unit Tests
- Player movement and interactions
- Inventory management
- Task completion logic
- Detection calculations

### Integration Tests
- Game scene loading
- NPC interaction flow
- Task reward distribution
- State persistence

### Playtests
- Game feel and balance
- Difficulty progression
- NPC behavior
- UI responsiveness

### Performance Testing
- Frame rate consistency
- Memory usage over time
- Asset loading times

## 5. Version Control Workflow

```bash
# Create feature branch
git checkout -b feature/task-system

# Make changes and commit
git add .
git commit -m "Add task completion rewards"

# Push to remote
git push origin feature/task-system

# Create Pull Request on GitHub
# - Request review
# - Address feedback
# - Merge to main
```

### Branch Naming
- `feature/description` - New features
- `bugfix/issue-name` - Bug fixes
- `docs/description` - Documentation updates
- `experimental/idea` - Experimental work

## 6. Build & Deployment

### Development Build
```bash
# Run in Godot Editor
# Press F5 or click Play
```

### Export Debug Build
```bash
# Windows
godot --export-debug "Windows Desktop" builds/debug/game.exe

# macOS
godot --export-debug "macOS" builds/debug/game.dmg

# Linux
godot --export-debug "Linux/X11" builds/debug/game
```

### Export Release Build
```bash
# Windows
godot --export-release "Windows Desktop" builds/release/game.exe

# macOS
godot --export-release "macOS" builds/release/game.dmg

# Linux
godot --export-release "Linux/X11" builds/release/game
```

## 7. Deployment Pipeline

### GitHub Actions (Optional CI/CD)

Create `.github/workflows/build.yml`:

```yaml
name: Build Game

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Export Game
        uses: Calinou/godot-actions@master
        with:
          args: --export-debug "Linux/X11" build/game
      - name: Upload Artifact
        uses: actions/upload-artifact@v2
        with:
          name: game-build
          path: build/
```

## 8. Configuration Management

### Game Config File (`config.json`)
```json
{
  "game": {
    "title": "School Cheating Simulator",
    "version": "0.1.0",
    "default_difficulty": "normal"
  },
  "graphics": {
    "resolution": "1920x1080",
    "fullscreen": false,
    "vsync": true
  },
  "audio": {
    "master_volume": 0.8,
    "music_volume": 0.6,
    "sfx_volume": 0.8
  },
  "gameplay": {
    "difficulty": "normal",
    "detection_difficulty": 1.0,
    "task_reward_multiplier": 1.0
  }
}
```

## 9. Save File Format

### Save Data Structure (JSON)
```json
{
  "save_version": 1,
  "player": {
    "position": {"x": 500, "y": 300},
    "coins": 150,
    "detention_count": 0,
    "suspicion_level": 20
  },
  "inventory": [
    {"item_id": "cheat_sheet_math", "quantity": 1},
    {"item_id": "key_math", "quantity": 1}
  ],
  "completed_tasks": ["pick_up_trash", "organize_books"],
  "active_tasks": ["clean_cafeteria"],
  "npc_relationships": {
    "teacher_001": 50,
    "staff_001": 30
  },
  "time": {
    "day": 1,
    "time_minutes": 720
  }
}
```

## 10. Debugging & Profiling

### Godot Debugger
- **Breakpoints**: Click line number in editor
- **Watch Variables**: Inspect values during pause
- **Console**: Print debug messages with `print()`

### Performance Profiling
- **Monitor**: View FPS, memory, draw calls in real-time
- **Profiler**: Analyze CPU/GPU usage per function
- **Frame Analysis**: Identify bottlenecks frame-by-frame

### Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Game crashes on startup | Check `_ready()` functions, missing node references |
| Low FPS | Profile with Monitor, reduce draw calls, optimize physics |
| Saves don't load | Verify save file format, check file permissions |
| NPCs not appearing | Check scene setup, verify node export paths |
| Input not working | Check InputMap in Project Settings, verify input names |

---

# Contributing Guidelines

## Getting Started

### 1. Fork & Clone
```bash
# Fork repository on GitHub
# Clone your fork
git clone https://github.com/YOUR_USERNAME/Game-making.git
cd Game-making
```

### 2. Create Feature Branch
```bash
# Create branch for your feature
git checkout -b feature/your-feature-name

# Examples:
# git checkout -b feature/add-principal-quests
# git checkout -b bugfix/detection-bug
# git checkout -b docs/update-architecture
```

### 3. Make Changes
- Write clear, documented code
- Follow GDScript style guide
- Keep commits focused and atomic
- Test your changes thoroughly

### 4. Commit & Push
```bash
# Stage changes
git add .

# Commit with clear message
git commit -m "Add principal quest system

- Implement quest assignment logic
- Add quest reward distribution
- Create principal dialogue system"

# Push to your fork
git push origin feature/your-feature-name
```

### 5. Create Pull Request
- Go to GitHub repository
- Click "New Pull Request"
- Select your branch
- Fill in PR description (what, why, how)
- Request reviewers
- Address feedback

## Code Guidelines

### GDScript Standards
```gdscript
# ✅ Good
func calculate_task_reward(difficulty: int, task_type: String) -> int:
    """Calculate reward coins based on difficulty and task type."""
    var base_reward = difficulty * 10
    var multiplier = 1.0
    
    if task_type == "principal":
        multiplier = 2.0
    elif task_type == "staff":
        multiplier = 1.5
    
    return int(base_reward * multiplier)

# ❌ Bad
func calc(d, t):
    b = d * 10
    m = 1
    if t == "p":
        m = 2
    return b * m
```

### Documentation
```gdscript
## Represents a game task/quest for the player
class_name Task
extends Node

## Task difficulty (1-5)
var difficulty: int

## Unique identifier
var task_id: String

## Check if task is completed
func is_completed() -> bool:
    return completion_status
```

### Commit Messages
```
Good:
  - "Add NPC detection range calculation"
  - "Fix player collision with obstacles"
  - "Update game design documentation"

Bad:
  - "fix stuff"
  - "changes"
  - "WIPS"
```

## Reporting Issues

### When Creating an Issue
1. **Check existing issues** - Avoid duplicates
2. **Use clear title** - "Bug: Player clips through walls" not "problem"
3. **Describe problem** - What happens vs. expected
4. **Steps to reproduce** - How to trigger the issue
5. **Include details**:
   - OS and Godot version
   - Screenshots or video
   - Error logs if available

### Issue Template
```markdown
## Description
Brief description of the issue.

## Steps to Reproduce
1. Start game
2. Move to classroom area
3. Try to open door
4. Issue occurs: [describe]

## Expected Behavior
Door should open when player has key.

## Actual Behavior
Door remains locked or crashes.

## Environment
- OS: Windows 11
- Godot: 4.2
- Branch: main
```

## Pull Request Process

### Before Submitting
- [ ] Code follows GDScript style guide
- [ ] All new functions have documentation
- [ ] Changes tested locally
- [ ] No breaking changes to existing code
- [ ] Commit messages are clear

### After Submitting
- [ ] Respond to review feedback promptly
- [ ] Update code based on suggestions
- [ ] Ensure all checks pass (CI/CD)
- [ ] Wait for approval from maintainers

## Types of Contributions

### Code
- New features
- Bug fixes
- Performance improvements
- Refactoring

### Documentation
- README updates
- Code comments
- Tutorial guides
- Architecture documentation

### Art & Audio
- Character sprites
- Background art
- Sound effects
- Music tracks

### Testing
- Unit tests
- Integration tests
- Playtest feedback
- Bug reports

## Communication

- **Discussions**: GitHub Discussions for ideas
- **Issues**: Bug reports and feature requests
- **Pull Requests**: Code reviews and feedback
- **Discord** (Optional): Real-time chat for team

## Code Review Checklist

When reviewing code:
- [ ] Code follows style guide
- [ ] Functions are documented
- [ ] No performance issues
- [ ] Tests are included
- [ ] Commit messages are clear
- [ ] No breaking changes

---

## Conclusion

This project guide provides a comprehensive foundation for developing the School Cheating Simulator in Godot. Use the design document for creative direction, the architecture guide for technical implementation, and the contributing guidelines for collaboration.

**Key Takeaways:**
- Well-organized project structure
- Clear separation of concerns
- Godot-specific best practices
- Comprehensive documentation
- Collaborative development workflow

**Next Steps:**
1. Set up Godot project
2. Implement core systems (GameManager, Player, NPC)
3. Create first level/scene
4. Add NPC interaction system
5. Implement task system
6. Add detection/stealth mechanics
7. Polish UI and game feel
8. Playtest and iterate

Good luck with your game development! 🎮
