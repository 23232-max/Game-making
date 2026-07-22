extends Node

## Game-wide constants
class_name GameConstants

# Time constants
const TIME_MORNING = 480      # 8:00 AM (minutes)
const TIME_LUNCH = 720        # 12:00 PM
const TIME_AFTERNOON = 960    # 4:00 PM
const TIME_END = 1440         # 11:59 PM

# Player constants
const MAX_CARRY_CAPACITY = 10
const PLAYER_SPEED = 200.0
const PLAYER_DETECTION_RANGE = 300.0
const MAX_DETENTION_COUNT = 3  # Game over after 3 detentions

# NPC constants
const TEACHER_DETECTION_RANGE = 250.0
const STAFF_DETECTION_RANGE = 350.0
const PRINCIPAL_DETECTION_RANGE = 200.0

# Task rewards
const TEACHER_REWARD_COINS = 5
const STAFF_REWARD_COINS = 20
const PRINCIPAL_REWARD_COINS = 100

# Suspicion
const SUSPICION_THRESHOLD = 100
const SUSPICION_DECAY_RATE = 1  # Per second

# Classes
var CLASSES = [
	"Mathematics",
	"English Literature",
	"History",
	"Science",
	"Languages",
	"Social Studies",
	"Art"
]
