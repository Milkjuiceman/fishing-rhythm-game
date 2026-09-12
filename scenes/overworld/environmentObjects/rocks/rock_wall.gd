extends StaticBody3D

var curr_quest = QuestManager.current_quest_id

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	QuestManager.quest_started.connect(_on_quest_started)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#if curr_quest == "q16":
	if curr_quest == "q16":
		queue_free()

func _on_quest_started(quest_id: String) -> void:
	curr_quest = quest_id
