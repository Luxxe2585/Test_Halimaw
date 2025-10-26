class_name FadingTongueEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Try to learn <Lose 50 Gold>"
	button2_text = "Leave"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Try to learn
			if map_event.run_stats.gold >= 50:
				map_event.run_stats.gold -= 50
				map_event.description.text = "You spend days trying to learn Magahat. So thankful are the elders that they also teach you something to help defend yourself. <Gain a Rare Card>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.button1.pressed.connect(func():
					_add_random_rare_card(map_event)
					map_event._finish_event()
				)
			else:
				map_event.description.text = "You don’t have enough gold to afford the lessons."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func(): map_event._finish_event())

		1: # Leave
			map_event.description.text = "It is regrettable but your quest must take precedence over language lessons."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func(): map_event._finish_event())


func _add_random_rare_card(map_event: MapEvent) -> void:
	if not map_event.char_stats or not map_event.char_stats.draftable_cards:
		return
	
	# Duplicate draftable cards array
	var available_cards: Array[Card] = map_event.char_stats.draftable_cards.duplicate_cards()
	
	# Filter only rare cards
	var rare_cards := available_cards.filter(
		func(card: Card):
			return card.rarity == Card.Rarity.RARE
	)
	
	# If no rare cards exist, exit safely
	if rare_cards.is_empty():
		return
	
	# Pick a random rare card
	var random_card: Card = RNG.array_pick_random(rare_cards)
	
	# Add it to the player’s deck
	map_event.char_stats.deck.add_card(random_card)
