class_name BalanceEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Harvest All"
	button2_text = "Harvest Some"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Harvest All
			map_event.description.text = "You were too greedy. Such disregard for balance angered the Lenggam, demon caretakers of poisonous and biting animals. You struggle and fight as they sink their fangs into your skin."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					var decay_curse = load("res://common_cards/curses/decay.tres")
					map_event.char_stats.deck.add_card(decay_curse)
					map_event._finish_event()
			)
		
		1:  # Harvest Some
			map_event.description.text = "This should be plenty for the journey ahead... Better not overharvest and risk angering the Lenggam. You'd rather not get poisoned. <10% Health Heal>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.heal(map_event.char_stats.max_health * 0.1)
					map_event._finish_event()
			)
