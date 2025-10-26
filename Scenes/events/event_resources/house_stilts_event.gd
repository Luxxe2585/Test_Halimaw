class_name HouseOnStiltsEvent
extends GameEvent

var selected_option: int = -1

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Accept"
	button2_text = "Decline"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0: # Accept
				map_event.description.text = "You accept their hospitality and rest for the night. <Heal 10% HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					var heal_amount = int(map_event.char_stats.max_health * 0.1)
					map_event.char_stats.heal(heal_amount)
					map_event._finish_event()
				)

			1: # Decline
				map_event.description.text = "You thank them but politely decline the offer."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					map_event._finish_event()
				)
