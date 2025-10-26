class_name KinshipEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Lend a hand"
	button2_text = "Refuse"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Lend a hand
			map_event.description.text = "Tired but fulfilled, you learn the strength of collective effort. <Lose 6 HP, Gain Card: Silhig>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				map_event.char_stats.take_damage(6)
				var silhig = load("res://characters/kudaman/cards/kudaman_sweep.tres")
				map_event.char_stats.deck.add_card(silhig)
				map_event._finish_event()
			, CONNECT_ONE_SHOT)

		1: # Refuse
			map_event.description.text = "They give you pitying looks but leave you alone."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				map_event._finish_event()
			, CONNECT_ONE_SHOT)
