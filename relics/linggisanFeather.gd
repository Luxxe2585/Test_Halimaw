class_name LinggisanFeatherRelic
extends Relic


func activate_relic(owner: RelicUI) -> void:
	if RNG.instance.randf() < 0.3:
		var player := owner.get_tree().get_nodes_in_group("player")
		var intangible_status = preload("res://statuses/intangible.tres")
		var status_effect := StatusEffect.new()
		var intangible := intangible_status.duplicate()
		intangible.duration = 1
		status_effect.status = intangible
		status_effect.execute(player)
		owner.flash()
