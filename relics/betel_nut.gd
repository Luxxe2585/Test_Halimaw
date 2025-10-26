extends Relic

@export var heal_amount := 6


func activate_relic(owner: RelicUI) -> void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		var heal_effect := HealEffect.new()
		heal_effect.amount = heal_amount
		heal_effect.execute([player])
		owner.flash()
