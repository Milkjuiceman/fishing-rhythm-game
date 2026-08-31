extends Label

var flag: bool
var quest_help: Node3D
var objectives

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	objectives = get_tree().get_nodes_in_group("quest_objectives")
	for objective in objectives:
		if objective.name == "QuestHelp":
			quest_help = objective

	flag = false
	text = "Press E for Quest help."
	pass
	
func _input(event):
	if event.is_action_pressed("questhelp_toggle") and !flag:
		position.x = -83.0
		scale.x = .82
		text = "Press E to remove Quest help."
		flag = true
		quest_help.show()
	elif event.is_action_pressed("questhelp_toggle") and flag:
		position.x = -80.0
		scale.x = 1.0
		text = "Press E for Quest help."
		flag = false
		quest_help.hide()
