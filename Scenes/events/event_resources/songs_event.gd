class_name SongsThatRememberEvent
extends GameEvent

var selected_option: int = -1

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Listen closely"
	button2_text = "Join in the chanting"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0:
				map_event.description.text = "The stories enlighten you with their richness, providing a new perspective on life. <Gain Random Card>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.button1.pressed.connect(
					func():
						_add_random_card(map_event)
						map_event._finish_event(),
					CONNECT_ONE_SHOT
				)

			1:
				map_event.description.text = "As you attempt to learn the verses, you hear echoes of voices of old. It is as if they are trying to reach out to you. <Gain 8 Max HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.button1.pressed.connect(
					func():
						map_event.char_stats.max_health += 8
						map_event.char_stats.heal(8)
						map_event._finish_event(),
					CONNECT_ONE_SHOT
				)

func _add_random_card(map_event: MapEvent) -> void:
	if not map_event.char_stats or not map_event.char_stats.draftable_cards:
		return
	
	var available_cards: Array[Card] = map_event.char_stats.draftable_cards.duplicate_cards()
	var random_card: Card = RNG.array_pick_random(available_cards)
	map_event.char_stats.deck.add_card(random_card)
