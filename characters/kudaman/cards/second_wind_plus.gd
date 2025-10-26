extends Card

const REGEN_STATUS = preload("res://statuses/regen.tres")

var regen_amount := 20


func get_default_tooltip() -> String:
	return tooltip_text



func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var regen := REGEN_STATUS.duplicate()
	regen.duration = regen_amount
	status_effect.status = regen
	status_effect.execute(targets)
	
