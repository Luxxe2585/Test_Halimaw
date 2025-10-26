# res://resources/relics/mango.gd
extends Relic

func initialize_relic(owner: RelicUI) -> void:
	var run = owner.get_tree().get_first_node_in_group("run")
	if run:
		run.character.max_health += 10
		run.character.health += 10
		owner.flash()
