class_name PlayerState
extends State

@onready var player : Player = get_tree().get_first_node_in_group("Player")

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Animation Names
var idle_anim: String = "idle"
var walk_anim: String = "walk"
var jump_anim: String = "jump"
var fall_anim: String = "fall"


# State Variables
var sprite_flipped = false

# Player States
@export_group("States")
@export var idle_state : PlayerState
@export var walk_state : PlayerState
@export var jump_state : PlayerState
@export var fall_state : PlayerState

var movement_key = "Movement"
var left_key = "Left"
var right_key = "Right"
var jump_key = "Jump"

# Input Action
var left_actions : Array =InputMap.action_get_events(left_key).map(func(action: InputEvent) -> String: return action.as_text().get_slice("(", 0))
var right_actions : Array =InputMap.action_get_events(right_key).map(func(action: InputEvent) -> String: return action.as_text().get_slice("(", 0))

# Utilities
func determine_sprite_flipped(event_text: String) -> void:
	if left_actions.find(event_text) != -1: sprite_flipped = true
	elif right_actions.find(event_text) != -1: sprite_flipped = false
	player.sprite.flip_h = sprite_flipped
	pass

func process_physics(delta : float) -> State:
	if (player.velocity.y < 0): return fall_state
	player.velocity.y += gravity * delta
	player.move_and_slide()
	return null

func exit(new_state : State = null) -> void:
	super()
	new_state.sprite_flipped = sprite_flipped
