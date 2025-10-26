class_name RageStatus
extends Status

var strength_stacks := 1
const STRENGTH_STATUS = preload("res://statuses/strength.tres")

var target_ref: WeakRef

func initialize_status(target: Node) -> void:
	target_ref = weakref(target)
	
	if not Events.enemy_damage_taken.is_connected(_on_damage_taken):
		Events.enemy_damage_taken.connect(_on_damage_taken)

func _on_damage_taken() -> void:
	var target = target_ref.get_ref()
	if not target:
		return
	
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	status_effect.status = strength
	status_effect.execute([target])

func get_tooltip() -> String:
	return tooltip % strength_stacks

# Clean up when status is removed
func _on_status_changed() -> void:
	if duration <= 0:
		if Events.enemy_damage_taken.is_connected(_on_damage_taken):
			Events.enemy_damage_taken.disconnect(_on_damage_taken)
