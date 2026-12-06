class_name PlayerWalkState
extends PlayerState

func enter() -> void:
	player.animation.play(walk_anim)
