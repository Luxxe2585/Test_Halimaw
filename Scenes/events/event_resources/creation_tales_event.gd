class_name CreationTaleEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Ask for more tales"
	button2_text = "Reflect on the myth"
	button3_text = "Sleep"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Ask for more tales
			map_event.description.text = "Countless myths and epics deepen your understanding, keeping you up for the night. You are exhausted by morning but the stories inspired you. <Lose 6 HP> <Gain Card: Isa Duwa>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				# Apply effects safely
				map_event.char_stats.health = max(0, map_event.char_stats.health - 6)
				
				var isa_duwa: Card = load("res://common_cards/isa_duwa.tres")
				if isa_duwa:
					map_event.char_stats.deck.add_card(isa_duwa)
				map_event._finish_event()
			, CONNECT_ONE_SHOT)

		1: # Reflect on the myth
			map_event.description.text = "The lessons on beginnings strengthen your spirit... <Gain 6 Max HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				map_event.char_stats.max_health += 6
				map_event._finish_event()
			, CONNECT_ONE_SHOT)

		2: # Sleep
			map_event.description.text = "Tired both physically and mentally, you turn in for the night. Let tomorrow's troubles be for future you to deal with. <Heal 10% HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				var heal_amount := int(map_event.char_stats.max_health * 0.1)
				map_event.char_stats.health = min(
					map_event.char_stats.health + heal_amount,
					map_event.char_stats.max_health
				)
				map_event._finish_event()
			, CONNECT_ONE_SHOT)
