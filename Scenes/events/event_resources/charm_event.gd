class_name CharmEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Ask about the charm"
	button2_text = ""
	button3_text = ""
	button1_enabled = true
	button2_enabled = false
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Ask about the charm
			map_event.description.text = "It's a lock of blonde hair he managed to get from a Kataw, a helpful siren with a child-like appearance. It has served him well for years. His only request is that you make good use of it too."
			map_event.update_buttons("Sell the Charm", true, "Keep it", true, "", false)
			map_event.connect_buttons()
			
			# Sell the Charm
			map_event.button1.pressed.connect(
				func():
					map_event.description.text = "You immediately sell the charm to the nearest trader. You are paid but a deep feeling of regret fills you. <Gain 50 Gold> <Gain Kulam: Regret>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					
					map_event.button1.pressed.connect(
						func():
							map_event.run_stats.gold += 50
							var regret_curse = load("res://common_cards/curses/regret.tres")
							map_event.char_stats.deck.add_card(regret_curse)
							map_event._finish_event()
					)
			)
			
			# Keep it
			map_event.button2.pressed.connect(
				func():
					map_event.description.text = "You keep the lock of blonde hair and wonder when you will find the time to fish for it to be useful."
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					
					map_event.button1.pressed.connect(
						func():
							map_event._finish_event()
					)
			)
