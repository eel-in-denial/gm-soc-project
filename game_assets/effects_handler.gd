extends Node2D
class_name EffectsHandler

var potion_icon_sprite: PackedScene = preload("uid://dydlhfcaewrif")
@export var parent: Node2D

var effects_count := 0
var effects_array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func handle_effect(potion_type: Potion.Type):
	if potion_type == Potion.Type.RESET:
		reset_effects()
	else:
		add_effect(potion_type)

func add_effect(potion_type: Potion.Type):
	if not potion_type in effects_array:
		effects_array.append(potion_type)
		effects_count += 1
		var new_effect_sprite: Sprite2D = potion_icon_sprite.instantiate()
		new_effect_sprite.position = Vector2(-16 * effects_count, -16)
		new_effect_sprite.frame = Potion.data[potion_type]["icon_frame"]
		add_child(new_effect_sprite)
		Potion.data[potion_type]["effect"].call(parent)
	
func reset_effects():
	effects_count = 0
	effects_array.clear()
	for child in get_children():
		child.queue_free()
	Potion.data[Potion.Type.RESET]["effect"].call(parent)
