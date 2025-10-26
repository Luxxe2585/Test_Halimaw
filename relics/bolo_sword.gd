extends Relic

const STRENGTH_STATUS := preload("res://statuses/strength.tres")

var stacks := 2

func activate_relic(owner: RelicUI) -> void:
	var battle = owner.get_tree().get_first_node_in_group("battle") as Battle
	if battle and battle.battle_stats.is_elite:
		var player := owner.get_tree().get_first_node_in_group("player") as Player
		if player:
			var strength = STRENGTH_STATUS.duplicate()
			var status_effect := StatusEffect.new()
			strength.stacks = stacks
			status_effect.status = strength
			status_effect.execute([player])
			owner.flash()
