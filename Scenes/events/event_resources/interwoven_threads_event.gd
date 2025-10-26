class_name InterwovenThreadsEvent
extends GameEvent

var selected_option: int = -1

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Ask to learn"
	button2_text = "Have your clothes mended <Pay 70 gold>"
	button3_text = "Watch respectfully"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index

		match button_index:
			0:
				map_event.description.text = "They guide your hand, teaching you patterns that mirror the nature around you. The rhythm of stitching reminds you of balance and patience. <Gain Card: Masakit Lipod>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return
					var costly_defense = load("res://characters/kudaman/cards/kudaman_costly_defense.tres")
					map_event.char_stats.deck.add_card(costly_defense)
					map_event._finish_event()
				, CONNECT_ONE_SHOT)

			1:
				if map_event.run_stats.gold >= 70:
					map_event.run_stats.gold -= 70
					map_event.description.text = "For a fair price, they stitch up the tears in your clothes and belongings. Somehow, their needlework feels protective. <Upgrade a card>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					map_event.button1.pressed.connect(func():
						if not is_instance_valid(map_event):
							return
						Events.open_deck_selector_upgrade.emit(1)
						Events.deck_selector_completed.connect(func(_cards):
							if not is_instance_valid(map_event):
								return
							map_event._finish_event()
						, CONNECT_ONE_SHOT)
					, CONNECT_ONE_SHOT)
				else:
					map_event.description.text = "You lack the gold to pay for their work."
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					map_event.button1.pressed.connect(func():
						if not is_instance_valid(map_event):
							return
						map_event._finish_event()
					, CONNECT_ONE_SHOT)

			2:
				map_event.description.text = "You sit quietly and observe, the soft repetition calming your spirit. <Heal 10 HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(func():
					if not is_instance_valid(map_event):
						return
					map_event.char_stats.heal(10)
					map_event._finish_event()
				, CONNECT_ONE_SHOT)
