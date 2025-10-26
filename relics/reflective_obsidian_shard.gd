extends Relic

func initialize_relic(owner: RelicUI) -> void:
	# Open deck selector to choose a card to duplicate
	Events.open_deck_selector_select.emit(1)
	Events.deck_selector_completed.connect(_on_card_selected.bind(owner))

func deactivate_relic(owner: RelicUI) -> void:
	Events.deck_selector_completed.disconnect(_on_card_selected)

func _on_card_selected(selected_cards: Array[Card], owner: RelicUI) -> void:
	if selected_cards.size() > 0:
		var card_to_duplicate = selected_cards[0]
		var run = owner.get_tree().get_first_node_in_group("run")
		if run:
			run.character.deck.add_card(card_to_duplicate.duplicate())
			owner.flash()
