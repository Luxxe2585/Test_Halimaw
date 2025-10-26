class_name QuizEvent
extends GameEvent

@export_multiline var correct_answer: String
@export_multiline var wrong_answer1: String
@export_multiline var wrong_answer2: String

const correct_pic1 = preload("res://assets/Events/libulan.png")
const incorrect_pic1 = preload("res://assets/Events/Kaptan.png")
const correct_pic2 = preload("res://assets/Events/alunsina.png")
const incorrect_pic2 = preload("res://assets/Events/Bulan.png")

# New: flavor text and image variants for correct/incorrect results
var correct_flavor_text1: String = "Libulan the God of Turtles and the Moon pats you encouragingly on the shoulder.'Good. You may prove yourself worthy yet.'"
var correct_flavor_text2: String = "'You are doing so well! I pray for your success and only hope that you can release my son from Saragnayan's clutches as well. Alunsina, Goddess of the Eastern Skies cheered."
var correct_eventpic1 = correct_pic1
var correct_eventpic2 = correct_pic2

var incorrect_flavor_text1: String = "Kaptan, Supreme God of the Sky sneers mockingly. 'Of course... Another fool.'"
var incorrect_flavor_text2: String = "'Have you been paying attention at all?' Bulan, Goddess of the Moon is saddened by your ignorance."
var incorrect_eventpic1 = incorrect_pic1
var incorrect_eventpic2 = incorrect_pic2

var selected_index := -1
var shuffled_options: Array[String]

func setup_buttons(map_event: MapEvent) -> void:
	# Randomize button order
	shuffled_options = [correct_answer, wrong_answer1, wrong_answer2]
	shuffled_options.shuffle()

	button1_text = shuffled_options[0]
	button2_text = shuffled_options[1]
	button3_text = shuffled_options[2]
	button1_enabled = true
	button2_enabled = true
	button3_enabled = true

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	if selected_index == -1:
		selected_index = button_index
		var choice := shuffled_options[button_index]

		if choice == correct_answer:
			_on_correct(map_event)
		else:
			_on_incorrect(map_event)


func _on_correct(map_event: MapEvent) -> void:
	var roll := RNG.instance.randi_range(1, 2)
	var flavor: String
	var picture: CompressedTexture2D

	if roll == 1:
		flavor = correct_flavor_text1
		picture = correct_eventpic1
	else:
		flavor = correct_flavor_text2
		picture = correct_eventpic2

	map_event.description.text = flavor
	if picture:
		map_event.eventpic.texture = picture

	map_event.update_buttons("Ok", true, "", false, "", false)
	map_event.connect_buttons()

	map_event.button1.pressed.connect(func():
		_apply_random_reward(map_event)
		map_event._finish_event()
	, CONNECT_ONE_SHOT)


func _on_incorrect(map_event: MapEvent) -> void:
	var roll := RNG.instance.randi_range(1, 2)
	var flavor: String
	var picture: CompressedTexture2D

	if roll == 1:
		flavor = incorrect_flavor_text1
		picture = incorrect_eventpic1
	else:
		flavor = incorrect_flavor_text2
		picture = incorrect_eventpic2

	map_event.description.text = flavor
	if picture:
		map_event.eventpic.texture = picture

	map_event.update_buttons("Ok", true, "", false, "", false)
	map_event.connect_buttons()

	map_event.button1.pressed.connect(func():
		_apply_random_punishment(map_event)
		map_event._finish_event()
	, CONNECT_ONE_SHOT)


# Rewards and punishments (unchanged)
func _apply_random_reward(map_event: MapEvent) -> void:
	var roll = RNG.instance.randf()
	if roll < 0.47:
		map_event.run_stats.gold += 20
	elif roll < 0.94:
		map_event.char_stats.heal(map_event.char_stats.max_health * 0.1)
	else:
		map_event.char_stats.heal(map_event.char_stats.max_health * 0.2)
		map_event.run_stats.gold += 40

func _apply_random_punishment(map_event: MapEvent) -> void:
	var roll = RNG.instance.randf()
	if roll < 0.45:
		map_event.char_stats.take_damage(map_event.char_stats.max_health * 0.1)
	elif roll < 0.9:
		var curses = [
			load("res://common_cards/curses/clumsy.tres"),
			load("res://common_cards/curses/decay.tres"),
			load("res://common_cards/curses/doubt.tres"),
			load("res://common_cards/curses/injury.tres"),
			load("res://common_cards/curses/normality.tres"),
			load("res://common_cards/curses/pain.tres"),
			load("res://common_cards/curses/regret.tres"),
			load("res://common_cards/curses/shame.tres"),
			load("res://common_cards/curses/writhe.tres"),
		]
		map_event.char_stats.deck.add_card(RNG.array_pick_random(curses))
	else:
		if not map_event.char_stats.deck.cards.is_empty():
			var card = RNG.array_pick_random(map_event.char_stats.deck.cards)
			map_event.char_stats.deck.remove_card(card)
