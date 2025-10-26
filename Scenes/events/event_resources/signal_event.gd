class_name TheSignalEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Enter the town and take your chances"
	button2_text = "Avoid the town"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:
			var roll = RNG.instance.randf()
			if roll < 0.5:
				map_event.description.text = "Something disturbs you from your sleep. As you open your eyes, a manananggal attacks you. You manage to escape, but not unscathed... <Lose 10% HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(
					func():
						map_event.char_stats.take_damage(map_event.char_stats.max_health * 0.1)
						map_event._finish_event()
				, CONNECT_ONE_SHOT)
			else:
				map_event.description.text = "You sleep untouched but your rest is anything but peaceful. The nagging feeling of wrongness prevented you from having a restful night."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(
					func():
						map_event._finish_event()
				, CONNECT_ONE_SHOT)
		
		1:
			map_event.description.text = "You trip and fall in the darkness. <Lose 8 HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.take_damage(8)
					map_event._finish_event()
			, CONNECT_ONE_SHOT)
