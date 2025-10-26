# res://resources/relics/lanzones.gd
extends Relic

func initialize_relic(owner: RelicUI) -> void:
	var run = owner.get_tree().get_first_node_in_group("run")
	if run:
		run.character.max_health += 7
		run.character.health += 7
		owner.flash()
