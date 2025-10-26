class_name BinaogEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Join in the festivities"
	button2_text = "Watch them from afar"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Join
			map_event.description.text = "Impressed by your willingness to learn, you receive a warm welcome. <Upgrade Card, Heal>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				map_event.char_stats.heal(20)
				Events.open_deck_selector_upgrade.emit(1)
				Events.deck_selector_completed.connect(func(_cards):
					if not is_instance_valid(map_event):
						return
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
			, CONNECT_ONE_SHOT)
		
		1:  # Watch
			map_event.description.text = "In their festive mood, they invite you to eat: <Heal 15>)"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				map_event.char_stats.heal(15)
				map_event._finish_event()
			, CONNECT_ONE_SHOT)
