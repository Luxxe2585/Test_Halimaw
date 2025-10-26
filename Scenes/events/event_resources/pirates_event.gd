class_name PiratesEvent
extends GameEvent

var selected_option: int = -1

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Confront them"
	button2_text = "Hide and wait"
	button3_text = "Make an offering"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0: # Confront
				map_event.description.text = "Bloodied but victorious, you climb aboard their ship. You give the plundered treasure to the people but not before pocketing something that caught your eye. <Lose 20% HP, Gain Relic>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					map_event.char_stats.take_damage(map_event.char_stats.max_health * 0.2)
					var run_node = map_event.get_tree().get_first_node_in_group("run") as Run
					if run_node:
						var relic = run_node._get_random_relic()
						if relic:
							run_node.relic_handler.add_relic(relic)
					map_event._finish_event()
				)

			1: # Hide
				map_event.description.text = "You watch as they burn down villages in the distance. The screams of terror and pain echo loudly in your ears. <Gain Kulam: Kahuyâ, Aligotó>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					var regret = load("res://common_cards/curses/regret.tres")
					var shame = load("res://common_cards/curses/shame.tres")
					map_event.char_stats.deck.add_card(regret)
					map_event.char_stats.deck.add_card(shame)
					map_event._finish_event()
				)

			2: # Offer
				map_event.description.text = "Satisfied by your offering and impressed by your courage, the Ilanan decide to spare the village and sail on. <Lose 50% gold>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					map_event.run_stats.gold = int(map_event.run_stats.gold * 0.5)
					map_event._finish_event()
				)
