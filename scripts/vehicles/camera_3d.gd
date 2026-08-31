extends Camera3D
## Updates camera position based on rhythm timing to follow note progression.
## Tied to Referee frame updates to maintain synchronization with gameplay.
## Author: Tyler Schauermann
## Date of last update: 04/02/2026
## Designed for simple camera tracking, can be extended for dynamic effects
## such as zoom, shake, or cinematic transitions.

@onready var scenery: Node3D = $"../scenery"

var d_color = Color("8b0000")
var f_color = Color("ff8c00")
var j_color = Color("006400")
var k_color = Color("00008b")

var d_tween: Tween
var f_tween: Tween
var j_tween: Tween
var k_tween: Tween

const original_y: float = -1.952


func _ready() -> void:
	position = Vector3(0, 4, 2)
	rotation = Vector3(-0.66, -PI, 0)


# ========================================
# CAMERA UPDATE
# ========================================

# Updates camera position based on rhythm timing
func _on_referee_process(frame_state: FrameState) -> void:
	position.z = frame_state.t * frame_state.note_speed - 2;
	scenery.update(position.z)


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_D:
				d_tween = flash_column($Column3, d_color, d_tween)
			KEY_F:
				f_tween = flash_column($Column2, f_color, f_tween)
			KEY_J:
				j_tween = flash_column($Column1, j_color, j_tween)
			KEY_K:
				k_tween = flash_column($Column0, k_color, k_tween)


func flash_column(column: MeshInstance3D, original_color: Color, tween: Tween) -> Tween:
	
	if tween:
		tween.kill()
	
	var material = column.get_active_material(0)
	var flash_color = original_color.lerp(Color.WHITE, 0.3)

	material.albedo_color = original_color

	tween = create_tween()
	
	tween.parallel().tween_property(column, "position:y", original_y + 0.3, 0.03)
	tween.parallel().tween_property(material, "albedo_color", flash_color, 0.03)
	
	tween.tween_property(column, "position:y", original_y, 0.15)
	tween.tween_property(material, "albedo_color", original_color, 0.15)

	return tween
