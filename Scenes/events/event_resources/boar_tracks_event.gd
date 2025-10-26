class_name BoarTracksEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Hunt"
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if button_index == 0:  
		map_event.description.text = "The world tilts on its axis as the air becomes heavy. There's a voice at the back of your mind. 'Always make requests to the Pig Master before catching one' You have been cursed."
		
		var curse = load("res://common_cards/curses/regret.tres")
		map_event.char_stats.deck.add_card(curse)
		
		map_event.update_buttons("Cook: Heal 15 HP, Gain Curse", true, "Leave", true, "", false)
		map_event.connect_buttons()
		
		# Connect the new button actions
		map_event.button1.pressed.disconnect(map_event._on_button1_pressed)
		map_event.button2.pressed.disconnect(map_event._on_button2_pressed)
		
		map_event.button1.pressed.connect(
			func():
				map_event.char_stats.heal(15)
				var another_curse = load("res://common_cards/curses/shame.tres")
				map_event.char_stats.deck.add_card(another_curse)
				map_event._finish_event()
		)
		
		map_event.button2.pressed.connect(
			func():
				map_event._finish_event()
		)
