class_name BalanceOfKuruduwaEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Steady yourself. <Lose 12 HP>"
	button2_text = "Seek a Beljan."
	button3_text = "Ignore it."
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Steady yourself
			map_event.description.text = "You try to work with what you have and focus your mind inwards. It isn't fixed but it will hold for now. In the process, you gain unique insight. <Gain card Antos>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.take_damage(12)
					var endure_card = load("res://characters/kudaman/cards/endure.tres")
					map_event.char_stats.deck.add_card(endure_card)
					map_event._finish_event()
			)

		1:  # Seek a Beljan (Pay 50 Gold)
			if map_event.run_stats.gold >= 50:
				map_event.description.text = "The beljan looks within you and extracts the impurities. Your shoulders feel a little lighter."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.button1.pressed.connect(
					func():
						map_event.run_stats.gold -= 50
						map_event._finish_event()
				)
			else:
				map_event.description.text = "You don't have enough gold to seek the Beljan's help."
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()

				map_event.button1.pressed.connect(
					func():
						map_event._finish_event()
				)

		2:  # Ignore it
			map_event.description.text = "Your body deteriorates, making you more vulnerable to the elements. You start coughing, a wet and rasping sound... <Reduce Max HP by 30%>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.max_health = int(map_event.char_stats.max_health * 0.7)
					map_event._finish_event()
			)
