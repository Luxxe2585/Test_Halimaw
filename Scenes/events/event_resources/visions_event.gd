class_name VisionsEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Trust the vision"
	button2_text = "Doubt the warning"
	button3_text = "Reflect on the vision"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:
			map_event.description.text = "Taking the necessary precautions, you travel through safer paths and avoid conflict. <Heal 10% HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.heal(map_event.char_stats.max_health * 0.1)
					map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
		
		1:
			map_event.description.text = "Dismissing the dream as a figment of your imagination, you continue to trek through your original path. After some time, you are ambushed. <Lose 15% HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.take_damage(map_event.char_stats.max_health * 0.15)
					map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
		
		2:
			map_event.description.text = "The fragments of the dream linger. Piecing them together provides you with insight that guide your next actions."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.max_health += 10
					map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
