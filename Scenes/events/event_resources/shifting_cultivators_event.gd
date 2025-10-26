class_name ShiftingCultivatorsEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Assist with the move"
	button2_text = "Share your supplies <Lose 40 Gold>"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Assist with the move
			map_event.description.text = "You are injured while working but the Palawano happily pay you for the trouble. <Lose 8 HP, Gain 12 Gold>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				map_event.char_stats.take_damage(8)
				map_event.run_stats.gold += 12
				map_event._finish_event()
			, CONNECT_ONE_SHOT)

		1: # Share supplies
			if map_event.run_stats.gold >= 40:
				map_event.run_stats.gold -= 40
				map_event.description.text = "They thank you for your supplies and share their own. <Heal 10% HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					var heal_amount = int(map_event.char_stats.max_health * 0.1)
					map_event.char_stats.heal(heal_amount)
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
			else:
				map_event.description.text = "You can't spare that much gold."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
