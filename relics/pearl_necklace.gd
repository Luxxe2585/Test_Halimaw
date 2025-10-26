# res://resources/relics/pearl_necklace.gd
extends Relic

const plated_status := preload("res://statuses/plated_armor.tres")

func activate_relic(owner: RelicUI) -> void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		
		var plated = plated_status.duplicate()
		var status_effect := StatusEffect.new()
		plated.stacks = 4
		status_effect.status = plated
		status_effect.execute([player])
		owner.flash()
