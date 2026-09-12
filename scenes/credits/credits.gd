extends Control

var scroll_speed: int = 50

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Credits.position.y -= delta * scroll_speed
	
	if $Credits.position.y < -1650:
		set_process(false)
		await get_tree().create_timer(1.0).timeout
		var return_scene = _get_return_scene()
		ScreenTransition.transition_to_scene(return_scene)
		
func _get_return_scene() -> String:
	if not has_node("/root/GameStateManager"):
		push_warning("[Judge] GameStateManager not found - using fallback")
		return "res://scenes/overworld/terrain/tutorial_lake.tscn"

	var gsm = get_node("/root/GameStateManager")

	if gsm.pending_transition.has("from_scene") and gsm.pending_transition.from_scene != "":
		return gsm.pending_transition.from_scene

	if gsm.current_save_data.current_scene_path != "":
		return gsm.current_save_data.current_scene_path

	push_warning("[Judge] No return scene found - using tutorial lake")
	return "res://scenes/overworld/terrain/tutorial_lake.tscn"
