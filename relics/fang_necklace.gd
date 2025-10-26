# res://resources/relics/fang_necklace.gd
extends Relic

const strength_status := preload("res://statuses/strength.tres")

func activate_relic(owner: RelicUI) -> void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		var strength = strength_status.duplicate()
		var status_effect := StatusEffect.new()
		strength.stacks = 2
		status_effect.status = strength
		status_effect.execute([player])
	
	var enemies = owner.get_tree().get_nodes_in_group("enemies")
	for enemy in enemies:
		var strength = strength_status.duplicate()
		var status_effect := StatusEffect.new()
		strength.stacks = 1
		status_effect.status = strength
		status_effect.execute(enemies)
	
	
	owner.flash()
