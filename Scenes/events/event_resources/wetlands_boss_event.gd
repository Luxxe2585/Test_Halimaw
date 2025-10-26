class_name TribesOfTheWetlandsEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Ok"
	button1_enabled = true
	button2_text = ""
	button2_enabled = false
	button3_text = ""
	button3_enabled = false
	map_event.connect_buttons()

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:
			# Step 1: Show new text and reset buttons
			map_event.description.text = "Their boats drift as they clamor atop them guided by spirits of the marsh. Peace, hard-won and sacred, has finally returned to their land. After the celebration they point you towards the mountains where Saragnayan resides."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			# Step 2: Next click finishes the event (one-shot)
			map_event.button1.pressed.connect(
				func(): map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
