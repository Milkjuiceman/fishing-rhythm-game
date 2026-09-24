extends Node3D
class_name SecretNPC

@export var npc_id: String = "NPC"
@export var quest_id: String = ""
@export var dialogueUI: CanvasLayer
@export var questPopup: CanvasLayer

@onready var interaction_area: Area3D = $Area3D
@onready var indicator: Sprite3D = $Indicator if has_node("Indicator") else null


# ========================================
# READY
# ========================================

func _ready() -> void:
	if GameStateManager.secret_boss_dialogue:
		interaction_area.body_entered.connect(_on_body_entered)
		QuestManager.quest_started.connect(_on_quest_assigned)
		QuestManager.active_quests_changed.connect(_update_indicator)
		_set_indicator(DialogueManager.has_new_lines(npc_id))

# ========================================
# PROCESS
# ========================================

func _process(_delta: float) -> void:
	# Continue dialogue when Enter is pressed.
	if DialogueManager.active and DialogueManager.current_npc == npc_id:
		_set_indicator(false)
		if Input.is_action_just_pressed("ui_accept"):
			get_viewport().set_input_as_handled()
			if is_instance_valid(DialogueManager.dialogueUI) and DialogueManager.dialogueUI.typing:
				DialogueManager.dialogueUI.finish_line()
			else:
				DialogueManager.next_line(npc_id)

# ========================================
# COLLISION
# ========================================

func _on_body_entered(body: Node3D) -> void:
	if not body is Boat:
		return

	var player = body.player
	if not player:
		return

	if not DialogueManager.active and DialogueManager.has_new_lines(npc_id):
		DialogueManager.start_dialogue(npc_id)
		interaction_area.queue_free()
		GameStateManager.secret_boss_dialogue = false

# ========================================
# HELPERS
# ========================================

func _set_indicator(value: bool) -> void:
	if indicator:
		indicator.visible = value

# ========================================
# QUEST EVENTS
# ========================================

func _on_quest_assigned(_qid) -> void:
	_update_indicator()

func _update_indicator(_active_quests = null) -> void:
	_set_indicator(DialogueManager.has_new_lines(npc_id))
