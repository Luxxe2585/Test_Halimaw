extends Card

const WEAK_STATUS = preload("res://statuses/weak.tres")
const EXPOSED_STATUS = preload("res://statuses/exposed.tres")


var weak_duration := 3
var exposed_duration := 3


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.duration = weak_duration
	status_effect.status = weak
	status_effect.execute(targets)
	
	var exposed_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = weak_duration
	status_effect.status = exposed
	status_effect.execute(targets)
	
