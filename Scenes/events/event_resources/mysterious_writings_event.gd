class_name MysteriousWritingsEvent
extends GameEvent

var step := 0

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Scavenge"
	button2_text = "Leave"
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0:  # Scavenge
			map_event.char_stats.take_damage(7)
			map_event.eventpic.texture = preload("res://assets/Events/Mysterious writing 2.png")
			map_event.description.text = "You rummage around, managing to injure your hands in the process. Discovering a muddied journal, you find yourself drawn to it. <Lose 7 HP>"
			map_event.update_buttons("Read the contents", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event.description.text = "The ink is ruined but some traces remain - a transcript of Ligbok chants, partly translated. Whoever this scholar was, they took a particular interest in the Suludnon... You meet an old lady on the road with similar symbols on her clothes. You return the book and are treated to a feast. <Gain Max Health>"
					map_event.update_buttons("Ok", true, "", false, "", false)
					map_event.connect_buttons()
					
					map_event.button1.pressed.connect(
						func():
							var hp_increase = RNG.instance.randi_range(4, 10)
							map_event.char_stats.max_health += hp_increase
							map_event.char_stats.heal(hp_increase)
							map_event._finish_event()
					)
			)
		
		1:  # Leave
			map_event.description.text = "As you take your leave, a single scrap of paper drifts to your direction. It contains writings of a language you cannot decipher. Highlighted at the bottom is just one word - Ligbok."
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			
			map_event.button1.pressed.connect(
				func():
					map_event._finish_event()
			)
