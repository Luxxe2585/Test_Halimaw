extends Card

const CLOAK_STATUS := preload("res://statuses/cloak.tres")

var regen_amount := 5


func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var cloak := CLOAK_STATUS.duplicate()
	cloak.stacks = regen_amount
	status_effect.status = cloak
	status_effect.sound = sound
	status_effect.execute(targets)
