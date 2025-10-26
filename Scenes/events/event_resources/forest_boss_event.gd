class_name ForestVictoryEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	print("DBG: ForestVictoryEvent.setup_buttons called")
	button1_text = "Ok"
	button1_enabled = true
	button2_text = ""
	button2_enabled = false
	button3_text = ""
	button3_enabled = false
	map_event.connect_buttons()

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	print("DBG: ForestVictoryEvent.handle_button_click called with index:", button_index)
	match button_index:
		0:
			map_event.description.text = "Their chants echo through the trees, a song of freedom after years of fear. You spend a short while among them, feeling the calm of the woods settle in your heart."
			map_event.update_buttons("Ok", true, "", false, "", false)

			# Add strong debug tracing here:
			print("DBG: ForestVictoryEvent.handle_button_click - reconnecting button1 to finish event")

			if map_event.button1.pressed.is_connected(_on_finish_proxy):
				map_event.button1.pressed.disconnect(_on_finish_proxy)
				print("DBG: ForestVictoryEvent - disconnected previous _on_finish_proxy")

			map_event.button1.pressed.connect(_on_finish_proxy.bind(map_event), CONNECT_ONE_SHOT)
			print("DBG: ForestVictoryEvent - connected button1 to _on_finish_proxy")

func _on_finish_proxy(map_event: MapEvent) -> void:
	print("DBG: ForestVictoryEvent._on_finish_proxy called — now calling map_event._finish_event()")
	map_event._finish_event()
