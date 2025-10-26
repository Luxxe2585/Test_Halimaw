class_name SlashAndBurnEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Accept"
	button2_text = "Decline"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Accept
			var success := RNG.instance.randf() < 0.5
			if success:
				map_event.description.text = "They thank you for your help: <Gain 60 Gold>"
				map_event.run_stats.gold += 60
			else:
				map_event.description.text = "You cut a sacred tree: <Lose 15 HP>"
				map_event.char_stats.take_damage(15)
			
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.button1.pressed.connect(
				func(): map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
		
		1:  # Decline
			map_event._finish_event()
