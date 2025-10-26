class_name FieldsAndForestsEvent
extends GameEvent

var selected_option: int = -1
var removed_card: Card = null

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Share supplies: Remove a card"
	button2_text = "Leave"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false


func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0: # Share supplies (remove card)
				Events.open_deck_selector_remove.emit(1)

				Events.deck_selector_completed.connect(func(cards: Array[Card]):
					if not is_instance_valid(map_event):
						return

					if cards.size() > 0:
						removed_card = cards[0]

						if removed_card.type == Card.Type.CURSE:
							map_event.description.text = "Displeased, the Ati chase you off. Tripping on something, you land harshly. <Lose 15 HP>"
							map_event.update_buttons("Ok", true, "", false, "", false)
						else:
							map_event.description.text = "Grateful for your help, they invite you to a humble meal. It may be simple, but it's warm and filling. <Heal 7 HP>"
							map_event.update_buttons("Ok", true, "", false, "", false)

						map_event.connect_buttons()
						map_event.button1.pressed.connect(func():
							if not is_instance_valid(map_event):
								return

							# Finalize effect safely
							if removed_card.type == Card.Type.CURSE:
								map_event.char_stats.take_damage(15)
							else:
								map_event.char_stats.heal(7)

							map_event._finish_event()
						, CONNECT_ONE_SHOT)
					else:
						map_event._finish_event()
				, CONNECT_ONE_SHOT)

				Events.deck_selector_exited.connect(func():
					if is_instance_valid(map_event) and not removed_card:
						map_event._finish_event()
				, CONNECT_ONE_SHOT)

			1: # Leave
				map_event.description.text = "Politely excusing yourself, you continue on your journey."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
