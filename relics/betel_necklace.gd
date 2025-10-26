extends Relic

const REGEN_STATUS:= preload("res://statuses/regen.tres")

var regen_stacks := 6

func activate_relic(owner: RelicUI) -> void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		var regen = REGEN_STATUS.duplicate()
		var status_effect := StatusEffect.new()
		regen.duration = regen_stacks
		status_effect.status = regen
		status_effect.execute([player])
		owner.flash()
		
