class_name TheHuntEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Hunt with them"
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false


func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Harvest All
			map_event.description.text = "Your hunt was successful. You feast with the hunters for the night. <Heal 10% Health>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.heal(map_event.char_stats.max_health * 0.1)
					map_event._finish_event()
			)
		
