class_name TheScoutEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Investigate the sound"
	button2_text = "Follow the fleeing villagers"
	button3_text = "Stand your ground"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:
			map_event.description.text = "You push through the trees, searching for the source. A dark bird flits overhead, its cries growing fainter as it swoops closer. Realization chills your spine. This is no ordinary bird. The tiktik is a scout… and where it goes, the Aswang follows. <Lose 9 HP, Gain Kulam: Pilás>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.take_damage(9)
					var curse = load("res://common_cards/curses/injury.tres")
					map_event.char_stats.deck.add_card(curse)
					map_event._finish_event()
			)
		1:
			map_event.description.text = "You rush after the others, barely escaping before danger arrives. Looking back, you swear you see it... an Aswang."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func(): map_event._finish_event())
		2:
			map_event.description.text = "You tighten your grip and wait. The cries cut short, replaced by silence. Then it emerges from the shadows... an Aswang. You survive the encounter, even got rewarded for it, but not unscathed. <Lose 30% HP, Gain 40 Gold>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(
				func():
					var dmg = int(map_event.char_stats.max_health * 0.3)
					map_event.char_stats.take_damage(dmg)
					map_event.run_stats.gold += 40
					map_event._finish_event()
			)
