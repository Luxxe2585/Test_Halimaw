class_name BuringcantadaEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Enter the house"
	button2_text = "Stay away"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Enter the house
			map_event.description.text = "Once inside, you spy a looming shadow. Too late, you realize the whispers were true. A massive figure rises, its eye glaring and tusks gnashing. You barely escape with your life. <Lose 20 HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.take_damage(20)
					map_event._finish_event()
			)
			
		1: # Stay away
			map_event.description.text = "Who knows if the rumors are true? You'd rather not take any chances."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event._finish_event()
			)
