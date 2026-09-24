extends MeshInstance3D

var curr_quest = QuestManager.current_quest_id
var direction
var objectives
var scene_path
@export var fish_not : Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	QuestManager.quest_started.connect(_on_quest_started)
	objectives = get_tree().get_nodes_in_group("quest_objectives")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var location = get_quest_location(curr_quest)
	point_to_objective(location)


func _on_quest_started(quest_id: String) -> void:
	curr_quest = quest_id


func point_to_objective(target: Vector3) -> void:
	target.y = global_position.y
	var local_target = get_parent().to_local(target)
	local_target.y = 0
	direction = local_target.normalized()
	rotation.y = atan2(direction.x, direction.z) + 90

func get_quest_location(quest_id: String) -> Vector3:
	match quest_id:
		"q1":
			return get_objective("PrimateLeaderNPC").global_position
		"q2":
			return get_objective("Quest2").global_position
		"q3":
			return get_objective("TheodoreNPC").global_position
		"q5":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			else:
				return get_objective("PrimateLeaderNPC").global_position
		"q6":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position
		"q7":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			else:
				return get_objective("BobNPC").global_position
		"q8":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("FjordArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position
		"q9":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("FjordArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position
		"q10":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			return get_objective("GeorgeNPC").global_position
		"q11":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("MineArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position
		"q12":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("MineArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			return get_objective("MineBossSpawner").global_position
		"q13":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/old_mine_area.tscn":
				return get_objective("IntersectionArea3").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			return get_objective("ChadNPC").global_position
		"q14":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/old_mine_area.tscn":
				return get_objective("IntersectionArea3").global_position
			elif scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("DeltaArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position
		"q15":
			if not is_visible_in_tree():
				fish_not.hide()
				self.show()
			scene_path = get_tree().current_scene.scene_file_path
			if scene_path == "res://scenes/overworld/terrain/fjord_area.tscn":
				return get_objective("IntersectionArea2").global_position
			elif scene_path == "res://scenes/overworld/terrain/old_mine_area.tscn":
				return get_objective("IntersectionArea3").global_position
			elif scene_path == "res://scenes/overworld/terrain/lake_intersection.tscn":
				return get_objective("DeltaArea").global_position
			elif scene_path == "res://scenes/overworld/terrain/tutorial_lake.tscn":
				return get_objective("IntersectionArea1").global_position
			return get_objective("DeltaBoss").global_position
		_:
			if is_visible_in_tree():
				fish_not.show()
				self.hide()
			return global_position # fallback if no quest exists
			
			
func get_objective(objective_name: String) -> Node3D:
	for objective in objectives:
		if objective.name == objective_name:
			return objective
			
	return null
