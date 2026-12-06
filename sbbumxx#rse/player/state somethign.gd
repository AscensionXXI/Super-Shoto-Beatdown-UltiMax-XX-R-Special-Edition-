extends PlayerState

func enter() -> void:
	super()
	player.animation.play(animation_name)

func exit() -> void:
	super()
	pass

func process_input(event : InputEvent) -> State:
	if event.is_action_pressed(punch): return punch_state
	elif event.is_action_pressed(energy_blast) and player.has_energy(): return energy_blast_state
	elif event.is_action_pressed(energy_guard) and player.has_energy(): return energy_guard_state
	elif event.is_action_pressed(kickc): return kick_state
	super(event)
	return null

func process_frame(delta : float) -> State:
	if Input.is_action_pressed(jump): return jump_state
	elif Input.is_action_pressed(left) or Input.is_action_pressed(right): return walk_state
	super(delta)
	return null

func process_physics(delta : float) -> State:
	super(delta)
	return null
