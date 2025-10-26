class_name SeaVesselEvent
extends GameEvent

var selected_option: int = -1
var removed_card: Card = null

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Loot the vessel"
	button2_text = "Barter like the datus: Remove a card"
	button3_text = "Leave"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true


func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0: # Loot the vessel
				map_event.description.text = "You break into the balangay and steal an important relic. As you escape from the enraged inhabitants, the relic pulses ominously. <Gain Relic, Gain Kulam: Mortalidad>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return

					var run_node = map_event.get_tree().get_first_node_in_group("run") as Run
					if run_node:
						var relic = run_node._get_random_relic()
						if relic:
							run_node.relic_handler.add_relic(relic)

					var curse = load("res://common_cards/curses/normality.tres")
					map_event.char_stats.deck.add_card(curse)
					map_event._finish_event()
				, CONNECT_ONE_SHOT)

			1: # Barter like the datus
				Events.open_deck_selector_remove.emit(1)

				Events.deck_selector_completed.connect(func(cards: Array[Card]):
					if not is_instance_valid(map_event):
						return

					if cards.size() > 0:
						removed_card = cards[0]
						map_event.description.text = "You barter with the people in the balangay. You exchange some old equipment for some gold. <Gain 45 Gold>"
						map_event.update_buttons("Ok", true, "", false, "", false)
						map_event.connect_buttons()

						map_event.button1.pressed.connect(func():
							if not is_instance_valid(map_event):
								return
							map_event.run_stats.gold += 45
							map_event._finish_event()
						, CONNECT_ONE_SHOT)
					else:
						map_event._finish_event()
				, CONNECT_ONE_SHOT)

				Events.deck_selector_exited.connect(func():
					if is_instance_valid(map_event) and not removed_card:
						map_event._finish_event()
				, CONNECT_ONE_SHOT)

			2: # Leave
				map_event.description.text = "You decide not to disturb the vessel and move on."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.butt_
