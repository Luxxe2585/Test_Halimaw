extends Card

const WEAK_STATUS = preload("res://statuses/weak.tres")

var weak_duration := 1


func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.duration = weak_duration
	status_effect.status = weak
	status_effect.execute(targets)
	
