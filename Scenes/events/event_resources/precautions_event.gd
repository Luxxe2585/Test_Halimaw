class_name PrecautionsEvent
extends GameEvent

var selected_option: int = -1

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Buy wards <Pay 45 Gold>"
	button2_text = "Ignore them"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_option == -1:
		selected_option = button_index
		
		match button_index:
			0: # Buy wards
				if map_event.run_stats.gold >= 45:
					map_event.run_stats.gold -= 45
					map_event.description.text = "Closing the windows, you hang shells of crabs and globefish on the ceiling and hang bolos on the walls. Surely, this will grant you a restful sleep. <Heal 10% HP>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					map_event.button1.pressed.connect(
						func():
							var heal_amount = int(map_event.char_stats.max_health * 0.1)
							map_event.char_stats.heal(heal_amount)
							map_event._finish_event()
					)
				else:
					map_event.description.text = "A horrifying creature with bat wings and bulging red eyes, an Awok, attacks you. They follow you as you escape into the forest at the dead of night. Managing to lose them, you struggle to bind your bleeding torso. <Lose 10% Max HP>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					map_event.button1.pressed.connect(
						func():
							var loss = int(map_event.char_stats.max_health * 0.1)
							map_event.char_stats.max_health -= loss
							map_event._finish_event()
					)

			1: # Ignore them
				map_event.description.text = "A horrifying creature with bat wings and bulging red eyes, an Awok, attacks you. They follow you as you escape into the forest at the dead of night. Managing to lose them, you struggle to bind your bleeding torso. <Lose 10% Max HP>"
				map_event.update_buttons("Ok", true, "", false, "", false)
				map_event.connect_buttons()
				map_event.button1.pressed.connect(
					func():
						var loss = int(map_event.char_stats.max_health * 0.1)
						map_event.char_stats.max_health -= loss
						map_event._finish_event()
				)
