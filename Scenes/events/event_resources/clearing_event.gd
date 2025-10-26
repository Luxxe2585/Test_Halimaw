class_name ClearingTheLandEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Make an offering <Pay 35 Gold>"
	button2_text = "Refuse to help"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Make an offering
			if map_event.run_stats.gold >= 35:
				map_event.run_stats.gold -= 35
				map_event.description.text = "Grateful for your help, the spirits give you their blessing. <Gain Card: Bendisyon>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						var blessing_card = load("res://characters/kudaman/cards/blessing.tres")
						map_event.char_stats.deck.add_card(blessing_card)
						map_event._finish_event()
				)
			else:
				map_event.description.text = "You don’t have enough gold to make the offering."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func(): map_event._finish_event())

		1: # Refuse to help
			map_event.description.text = "Unwilling to spare the effort, you continue on your way."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func(): map_event._finish_event())
