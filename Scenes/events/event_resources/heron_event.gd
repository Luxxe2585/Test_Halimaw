class_name TheHeronEvent
extends GameEvent

var selected_option: int = -1
var removed_card: Card = null

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Make an offering: Remove a card"
	button2_text = "Bow respectfully"
	button3_text = "Dare to approach"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index
		
		match button_index:
			0:  # Make offering
				Events.open_deck_selector_remove.emit(1)
				Events.deck_selector_completed.connect(
					func(cards: Array[Card]):
						if cards.size() > 0:
							removed_card = cards[0]
							if removed_card.type == Card.Type.CURSE:
								map_event.description.text = "Displeased with your offering, it lashes out once and flies away without another glance. <Lose 9 HP>"
								map_event.update_buttons("Ok", true, "", false, "", false)
							else:
								map_event.description.text = "It cautiously takes your offering in its beak. It spreads its massive wings and takes flight, leaving behind a single glowing feather."
								map_event.update_buttons("Ok", true, "", false, "", false)
						map_event.connect_buttons()
				, CONNECT_ONE_SHOT)
				
				Events.deck_selector_exited.connect(
					func():
						if not removed_card:
							map_event._finish_event()
				, CONNECT_ONE_SHOT)
				
			1:  # Bow respectfully
				map_event.description.text = "It gazes at you as you bask in the presence of such a mystical creature. Then, it spreads its massive wings and takes flight. + Max HP"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						map_event.char_stats.max_health += 10
						map_event.char_stats.heal(10)
						map_event._finish_event()
				)
				
			2:  # Dare to approach
				map_event.description.text = "As you step closer, its demeanor shifts. It looks at you searchingly. A name comes to mind.... 'Linggisan'. Recognizing its name, it joyfully takes you on a ride."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						var feather_cloak_card = load("res://characters/kudaman/cards/feather_cloak.tres")
						map_event.char_stats.deck.add_card(feather_cloak_card)
						map_event._finish_event()
				)
	else:
		if selected_option == 0:
			if removed_card and removed_card.type == Card.Type.CURSE:
				map_event.char_stats.take_damage(map_event.char_stats.max_health * 0.1)
			else:
				var feather_relic = LinggisanFeatherRelic.new()
				map_event.relics.add_relic(feather_relic)
			map_event._finish_event()
