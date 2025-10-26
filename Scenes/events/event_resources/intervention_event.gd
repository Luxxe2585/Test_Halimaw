class_name InterventionEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Intervene: Lose HP"
	button2_text = "Leave"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Intervene
			var success = RNG.instance.randf() < 0.5
			if success:
				map_event.description.text = "You catch the siren's attention, attempting to placate them somehow. The child-like creature relents their control over the sea and disappears into the water. The man from earlier offers endless gratitude for saving his life and swears not to offend the kataw again. <Gain 50 Gold>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						map_event.run_stats.gold += 50
						map_event._finish_event()
				)
			else:
				map_event.description.text = "Your attempts to calm the child-like creature backfires. After drowning the man, they direct their efforts toward you. Luckily, you at least managed to avoid drowning. <Lose 15 Health>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				
				map_event.button1.pressed.connect(
					func():
						map_event.char_stats.take_damage(15)
						map_event._finish_event()
				)
		
		1:  # Leave
			map_event.description.text = "Realizing what is happening, you make your quiet escape. To offend a siren capable of controlling the sea... How foolish..."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event._finish_event()
			)
