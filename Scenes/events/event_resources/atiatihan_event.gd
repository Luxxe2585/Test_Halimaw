class_name AtiAtihanEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Join in the festivities"
	button2_text = "Watch from afar"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Join in the festivities
			map_event.description.text = "Entering the crowd, you join in the dance as joy and laughter surrounds you. You indulge in the feast as they tell stories of the Barter of Panay. You even get a kiss from a lovely lady. <Heal 10 HP, Gain card Haluk>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.heal(10)
					var lovers_kiss = load("res://characters/kudaman/cards/lovers_kiss.tres")
					map_event.char_stats.deck.add_card(lovers_kiss)
					map_event._finish_event()
			)

		1:  # Watch from afar
			map_event.description.text = "Content with simply watching the merrymaking, you remain in the sidelines, calmly appreciating the atmosphere around you. <Heal 10 HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.heal(10)
					map_event._finish_event()
			)
