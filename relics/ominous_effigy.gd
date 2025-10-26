# res://resources/relics/ominous_effigy.gd
extends Relic

const weak_status := preload("res://statuses/weak.tres")

func activate_relic(owner: RelicUI) -> void:
	var enemies = owner.get_tree().get_nodes_in_group("enemies")
	for enemy in enemies:
		var weak = weak_status.duplicate(true)
		var status_effect := StatusEffect.new()
		weak.duration = 1
		status_effect.status = weak
		status_effect.execute([enemy])
		owner.flash()
