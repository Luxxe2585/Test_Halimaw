class_name TheCollectionEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Open the jar"
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  
			map_event.description.text = "The jar is filled with coins coins. <Gain 70 gold>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			
			map_event.button1.pressed.connect(
				func():
						map_event.run_stats.gold += 70
						map_event._finish_event()
			)
