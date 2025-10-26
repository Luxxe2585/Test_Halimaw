class_name QuizIntroEvent
extends GameEvent

var step := 0

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Continue" if step < 2 else "I am ready."
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false

func handle_button_click(_button_index: int, map_event: MapEvent) -> void:
	step += 1
	match step:
		1:
			map_event.description.text = "Their voices echo all around, powerful and ethereal, but somehow fully coherent despite the cacophony. 'Prove to us', they command,  'Prove that you have learned and grown from your journey. Grown enough at least that you may eventually prove worthy of facing our brother, Saragnayan.'"
			map_event.eventpic.texture = preload("res://assets/Events/Untitled85_20251013181126.png")
		2:
			map_event.description.text = "You know enough about the gods to know that this was not a request. If you have any hope of escaping this darkness you can only play along and answer as best as you can because they are as likely to assist you as they are to curse you depending on your answers."
		3:
			# Hand over to the quiz event sequence
			var run_node = map_event.get_tree().get_first_node_in_group("run") as Run
			run_node.event_system.start_quiz_sequence()
			
			return
			
	setup_buttons(map_event)
	map_event.update_buttons(button1_text, true, "", false, "", false)
	map_event.connect_buttons()
