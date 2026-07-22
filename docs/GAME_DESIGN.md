# Game Design Document: School Cheating Simulator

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

### Areas (Expandable)
- Classrooms
- Hallways
- Cafeteria
- Janitor's closet / Storage areas
- Principal's office
- Teacher's lounge
- School courtyard
- Library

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

**Classes Requiring Cheat Sheets** (expandable):
- Mathematics
- English Literature
- History
- Science
- Languages (e.g., Spanish, French)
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

**Cheat Sheets**:
- Goal items
- Needed to pass tests (earn points)
- Can be stolen, earned, or unlocked

## 4. Characters & NPCs

### Teachers
- **Personality**: Helpful but busy
- **Tasks**: Simple chores (easy)
- **Rewards**: Coins, random answers
- **Detection**: Will report if you steal from their classroom
- **Schedule**: Present during class, office hours, lunch duty

### Cafeteria Staff
- **Personality**: Stern, organized
- **Tasks**: Complex cleaning/organizing (medium-hard)
- **Rewards**: Keys, coins
- **Detection**: Strict about unauthorized areas
- **Schedule**: During meal times and after school

### Cleaning Staff
- **Personality**: Observant, thorough
- **Tasks**: Deep cleaning, maintenance (medium-hard)
- **Rewards**: Keys, coins
- **Detection**: Roam multiple areas
- **Schedule**: Before school, after school, between classes

### Principal
- **Personality**: Mysterious, demanding
- **Tasks**: Special quests (hard)
- **Rewards**: Large coin amounts, unique items
- **Detection**: Can expel player if caught too many times
- **Schedule**: Office during business hours

### Other Students
- **Role**: Can warn you of approaching staff, or distract them
- **Interaction**: May require coins/favors
- **Randomness**: Vary their presence and helpfulness

## 5. Player Progression

### Objectives
1. **Early Game**: Complete easy teacher tasks, gather initial coins
2. **Mid Game**: Unlock staff tasks, acquire first keys, steal basic cheat sheets
3. **Late Game**: Complete principal quests, acquire all cheat sheets, avoid detection
4. **Win Condition**: Acquire all necessary cheat sheets before exams

### Failure Conditions
1. Get caught multiple times (detention count)
2. Fail to acquire enough cheat sheets by exam day
3. Principal expulsion

## 6. Systems & Mechanics

### 6.1 Time System
- **Day Structure**: Morning → Classes → Lunch → Afternoon → After School
- **Time Passes**: With each action or location change
- **Event Timing**: Some tasks/NPCs only available at certain times

### 6.2 Stealth System
- **Visibility**: Stay out of line of sight
- **Noise**: Avoid making unnecessary sounds
- **Suspicion**: Repeated rule-breaking increases detection risk
- **Distraction**: Use other students or events to divert attention

### 6.3 Inventory System
- **Carry Limit**: Physical space restricts items
- **Item Types**: Cheat sheets, coins, keys, tools, evidence
- **Storage**: Can hide items in lockers or safe spots

### 6.4 Relationship System (Optional)
- **Trust**: Complete tasks to build trust with NPCs
- **Reputation**: Getting caught damages reputation
- **Unlock**: Higher trust unlocks better tasks/rewards

## 7. Win Conditions

**Victory**: 
- Acquire all cheat sheets for required classes
- Successfully pass all exams (or accumulate enough answers)
- Avoid too many detentions
- Complete the game day without expulsion

## 8. Future Features (Nice-to-Haves)

- Multiple difficulty levels
- Procedural task generation
- NPC schedules that vary day-to-day
- Dialogue system with branching paths
- Mini-games for specific tasks
- Leaderboard (speed runs, coins earned, etc.)
- New Game Plus with harder content
- Mod support

## 9. Art & Audio Direction

### Visual Style
- [Pixel art / 3D / Hand-drawn / Other - specify]
- Retro school setting aesthetic
- Clear visual indicators for detection/suspicion

### Audio
- Background music for different locations
- Alert sound for near-detection
- Footstep audio for stealth feedback
- Voice acting (optional)

## 10. Target Audience

- Casual gamers
- Puzzle/stealth game enthusiasts
- Students (humor about school)
- Age Rating: T for Teen (mild themes, no graphic content)
