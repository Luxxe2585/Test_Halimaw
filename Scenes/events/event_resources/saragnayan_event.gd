class_name SaragnayanEvent
extends GameEvent

var step := 0

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Ok"
	button1_enabled = true
	button2_text = ""
	button2_enabled = false
	button3_text = ""
	button3_enabled = false
	map_event.connect_buttons()

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match step:
		0:
			# Step 1: Finding the boar
			map_event.description.text = "You find the boar. After a titanic battle that lays waste to a valley you see something glowing from its chest. Cutting it out you see a giant glowing human heart."
			map_event.eventpic.texture = preload("res://assets/Events/Boar.png")
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			# Advance to next step
			step = 1
			map_event.button1.pressed.connect(
				func(): handle_button_click(0, map_event),
				CONNECT_ONE_SHOT
			)

		1:
			# Step 2: Eating the heart and fighting Saragnayan
			map_event.description.text = "You cook the heart and eat it. After the final swallow you hear the enraged screams of Saragnayan. He rushes toward you and you fight. However, losing his heart has weakened him considerably and you defeat him quite easily."
			map_event.eventpic.texture = preload("res://assets/Events/Saragnayan.png")
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			# Next click finishes the event
			step = 2
			map_event.button1.pressed.connect(
				func(): map_event._finish_event(),
				CONNECT_ONE_SHOT
			)
