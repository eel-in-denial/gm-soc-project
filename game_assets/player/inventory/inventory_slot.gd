class_name inventory_slot
extends Sprite2D

@export var potion_sprite: Sprite2D
var p_type: Potion.Type


func empty() -> void:
	potion_sprite.visible = false

func store_potion(type: Potion.Type) -> void:
	potion_sprite.visible = true
	p_type = type
	potion_sprite.frame = _type_to_frame()
	

func is_empty() -> bool:
	return not potion_sprite.visible

func get_potion() -> Potion.Type:
	return p_type


func _type_to_frame() -> int:
	match p_type:
		Potion.Type.RESET:
			return 4
		Potion.Type.SPEED_UP:
			return 6
		Potion.Type.STRENGTH:
			return 7
		_:
			return 0
