extends Relic

func initialize_relic(owner: RelicUI) -> void:
	# Modify the draw pile view to show cards in order
	var battle_ui = owner.get_tree().get_first_node_in_group("battle_ui") as BattleUI
	if battle_ui and battle_ui.draw_pile_view:
		battle_ui.draw_pile_view.randomized = false
		owner.flash()
