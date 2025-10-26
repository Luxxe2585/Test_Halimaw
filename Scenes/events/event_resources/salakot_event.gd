class_name SalakotEvent
extends GameEvent

var removed_card: Card = null
var selected_option: bool = false

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Trade for a keepsake: Remove a card"
	button2_text = "Leave"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option:
		map_event._finish_event()
		return
	
	selected_option = true
	
	match button_index:
		0:
			Events.open_deck_selector_remove.emit(1)

			Events.deck_selector_completed.connect(func(cards: Array[Card]):
				if not is_instance_valid(map_event):
					return

				if cards.size() > 0:
					removed_card = cards[0]
					map_event.description.text = "The salakot is a comforting weight in your bag. <Gain 4 Max HP>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()

					map_event.button1.pressed.connect(func():
						if is_instance_valid(map_event):
							map_event.char_stats.max_health += 4
							map_event._finish_event()
					, CONNECT_ONE_SHOT)
				else:
					map_event._finish_event()
			, CONNECT_ONE_SHOT)

			Events.deck_selector_exited.connect(func():
				if is_instance_valid(map_event) and not removed_card:
					map_event._finish_event()
			, CONNECT_ONE_SHOT)

		1:
			map_event.description.text = "You leave without the keepsake."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(func():
				if is_instance_valid(map_event):
					map_event._finish_event()
			, CONNECT_ONE_SHOT)
