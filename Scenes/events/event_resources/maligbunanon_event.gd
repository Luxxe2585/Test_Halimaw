class_name MaglimbunganonEvent
extends GameEvent

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Pass through respectfully"
	button2_text = "Sprinkle salt"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:
			map_event.description.text = "You bow your head as you make your way through, hoping not to anger any spirits. The air feels lighter, as if the spirits are pleased. <Gain 4 Max HP>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(
				func():
					map_event.char_stats.max_health += 4
					map_event.char_stats.heal(map_event.char_stats.max_health)
					map_event._finish_event()
			)
		1:
			map_event.description.text = "The air shifts violently, a tall figure flickers into view, its face twisting in anger. You stagger away, shaken and cursed. <Lose 5% HP, Gain Kulam: Agutíng>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(
				func():
					var loss = int(map_event.char_stats.max_health * 0.05)
					map_event.char_stats.take_damage(loss)
					var curse = load("res://common_cards/curses/decay.tres")
					map_event.char_stats.deck.add_card(curse)
					map_event._finish_event()
			)
