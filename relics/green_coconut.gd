# res://resources/relics/green_coconut.gd
extends Relic

func initialize_relic(owner: RelicUI) -> void:
	var run = owner.get_tree().get_first_node_in_group("run")
	if run:
		run.character.max_health += 14
		run.character.health = run.character.max_health
		owner.flash()
