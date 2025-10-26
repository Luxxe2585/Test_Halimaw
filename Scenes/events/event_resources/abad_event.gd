class_name AbadEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Take a ribbon"
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	map_event.description.text = "The spirit allows you to take a ribbon and leave peacefully. You tie it to your arm and you feel vitality course through you."
	map_event.update_buttons("Ok", true, "", false, "", false)
	map_event.connect_buttons()

	map_event.button1.pressed.connect(
		func():
			map_event.char_stats.max_health += 15
			map_event._finish_event()
	, CONNECT_ONE_SHOT)
