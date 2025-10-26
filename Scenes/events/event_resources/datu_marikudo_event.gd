class_name DatuMarikudoEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Listen to more stories"
	button2_text = "Leave"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Listen to more stories
			map_event.description.text = "Delighted by your willingness to listen to an old man's ramblings, he offers you a gift to help you on the road. <Gain 25 Gold>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func():
				map_event.run_stats.gold += 25
				map_event._finish_event()
			)

		1: # Leave
			map_event.description.text = "Politely excusing yourself, you continue on your journey."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func(): map_event._finish_event())
