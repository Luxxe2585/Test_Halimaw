extends Card

const  SOUL_SIPHON_STATUS = preload("res://statuses/soul_siphon.tres")


func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], _modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var soul_siphon := SOUL_SIPHON_STATUS.duplicate()
	
	soul_siphon.stacks = 1
	status_effect.sound = sound
	status_effect.status = soul_siphon
	status_effect.execute(targets)
