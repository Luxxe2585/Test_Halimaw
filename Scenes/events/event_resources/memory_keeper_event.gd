class_name MemoryKeeperEvent
extends GameEvent

var selected_option: int = -1
var removed_card: Card = null

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Listen"
	button2_text = "Share your own story <Remove a card>"
	button3_text = "Leave quietly"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0: # Listen
				map_event.description.text = "Her chanting lingers in your mind, stories and lessons of old strengthening your mind. <Gain Card: Amba Ispirito>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return
					var spirit_chant = load("res://characters/kudaman/cards/spirit_chant.tres")
					map_event.char_stats.deck.add_card(spirit_chant)
					map_event._finish_event()
				, CONNECT_ONE_SHOT)

			1: # Share your story
				Events.open_deck_selector_remove.emit(1)
				Events.deck_selector_completed.connect(func(cards: Array[Card]):
					if not is_instance_valid(map_event):
						return
					if cards.size() > 0:
						removed_card = cards[0]
						map_event.description.text = "You offer your own tale. She smiles and praises your story."
						map_event.update_buttons("Ok", true, "", false, "", false)
						map_event.connect_buttons()
						map_event.button1.pressed.connect(func():
							if not is_instance_valid(map_event):
								return
							map_event._finish_event()
						, CONNECT_ONE_SHOT)
				, CONNECT_ONE_SHOT)
				
				Events.deck_selector_exited.connect(func():
					if is_instance_valid(map_event) and not removed_card:
						map_event._finish_event()
				, CONNECT_ONE_SHOT)

			2: # Leave quietly
				map_event.description.text = "Unwilling to disturb the peace, you bow and make your departure."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
