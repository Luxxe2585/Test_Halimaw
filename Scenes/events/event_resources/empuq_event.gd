class_name WhispersOfEmpuqEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Pay your respect:"
	button2_text = "Ignore it."
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Pay your respect
			if map_event.run_stats.gold >= 50:
				map_event.description.text = "A huge humanoid shape makes itself known from the clouds. You feel a heavy presence surround you but as he gives you a nod you feel vitality course through you."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						map_event.run_stats.gold -= 50
						map_event.char_stats.max_health += 9
						map_event.char_stats.heal(9)
						map_event._finish_event()
				)
				
				
			else:
				map_event.description.text = "You don't have enough gold to pay your respect properly."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						map_event._finish_event()
				)
		
		1:  # Ignore it
			map_event.description.text = "Your arms suddenly feel heavy and you hear a voice boom out in the distance. 'Your disrespect has been noted.'"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					var normality_curse = load("res://common_cards/curses/normality.tres")
					map_event.char_stats.deck.add_card(normality_curse)
					map_event._finish_event()
			)
