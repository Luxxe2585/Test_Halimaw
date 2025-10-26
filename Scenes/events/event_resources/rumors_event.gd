class_name RumorsEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Take your chances"
	button2_text = "Leave"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Take chances
			var success = RNG.instance.randf() < 0.7
			if success:
				map_event.description.text = "[70%] You are accosted by snakes and wild critters sent by their demon caretakers <Gain Curse : writhe> As you make a mad dash back the way you came, you manage to snag something that caught your eye. <Gain random Relic>"
				
				# Add curse
				var curse = load("res://common_cards/curses/writhe.tres")
				map_event.char_stats.deck.add_card(curse)
				
				# Add random relic
				var run_node = map_event.get_tree().get_first_node_in_group("run") as Run
				if run_node:
					var relic = run_node._get_random_relic()
					if relic:
						run_node.relic_handler.add_relic(relic)
			else:
				map_event.description.text = "[30%] You are accosted by snakes and wild critters sent by their demon caretakers <Gain Writhe>"
				
				# Add curse
				var curse = load("res://common_cards/curses/writhe.tres")
				map_event.char_stats.deck.add_card(curse)
			
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event._finish_event()
			)
		
		1:  # Leave
			map_event.description.text = "Better safe than sorry. In the distance, you hear the faint sound of hissing. You'd rather not get bitten by whatever's making that sound."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event._finish_event()
			)
