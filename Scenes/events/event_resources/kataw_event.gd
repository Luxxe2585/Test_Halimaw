class_name KatawEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Greet them nicely"
	button2_text = "Run away"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Greet nicely
			map_event.description.text = "They smile at you and run off happily. After some time, they return with a shiny gift cradled in webbed hands. <Gain 45 Gold>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				map_event.run_stats.gold += 45
				map_event._finish_event()
			, CONNECT_ONE_SHOT)

		1: # Run away
			map_event.description.text = "You know what creature this is but you have no idea what a Kataw is capable of. You run away to be safe."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				map_event._finish_event()
			, CONNECT_ONE_SHOT)
