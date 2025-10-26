class_name GreatCleansingEvent
extends GameEvent

var removed_card: Card = null
var outcome_heal_full: bool = false

func setup_buttons(map_event: MapEvent) -> void:
	button1_text = "Join the ritual: Remove a card"
	button2_text = "Make an offering: Pay 50% Gold"
	button3_text = ""
	button1_enabled = true
	button2_enabled = true
	button3_enabled = false

func handle_button_click(button_index: int, map_event: MapEvent) -> void:
	match button_index:
		0: # Join the ritual
			map_event.description.text = "You approach the cleansing circle, ready to part with a part of yourself..."
			map_event.update_buttons("Select a card", true, "", false, "", false)
			map_event.connect_buttons()

			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return

				# Open the selector inside the button handler
				Events.open_deck_selector_remove.emit(1)
				Events.deck_selector_completed.connect(func(cards: Array[Card]):
					if not is_instance_valid(map_event):
						return

					if cards.size() == 0:
						map_event._finish_event()
						return

					removed_card = cards[0]
					outcome_heal_full = RNG.instance.randf() < 0.5

					if outcome_heal_full:
						map_event.description.text = "The air feels cleaner, the world just a bit brighter... <Heal to full>"
						map_event.update_buttons("Ok", true, "", false, "", false)
						map_event.connect_buttons()
						map_event.button1.pressed.connect(func():
							if not is_instance_valid(map_event):
								return
							map_event.char_stats.heal(map_event.char_stats.max_health)
							map_event._finish_event()
						, CONNECT_ONE_SHOT)
					else:
						map_event.description.text = "A mistake disrupts the process. You feel the weight of unseen consequences. <Lose 10 Max HP>"
						map_event.update_buttons("Ok", true, "", false, "", false)
						map_event.connect_buttons()
						map_event.button1.pressed.connect(func():
							if not is_instance_valid(map_event):
								return
							map_event.char_stats.max_health = max(1, map_event.char_stats.max_health - 10)
							if map_event.char_stats.health > map_event.char_stats.max_health:
								map_event.char_stats.health = map_event.char_stats.max_health
							map_event._finish_event()
						, CONNECT_ONE_SHOT)
				, CONNECT_ONE_SHOT)
			, CONNECT_ONE_SHOT)

		1: # Make an offering
			map_event.description.text = "You feel an invisible force strengthening you, blessing you with a hidden power. <Upgrade 5 random cards>"
			map_event.update_buttons("Ok", true, "", false, "", false)
			map_event.connect_buttons()
			map_event.button1.pressed.connect(func():
				if not is_instance_valid(map_event):
					return
				map_event.run_stats.gold = int(map_event.run_stats.gold * 0.5)
				_upgrade_random_cards(map_event, 5)
				map_event._finish_event()
			, CONNECT_ONE_SHOT)


func _upgrade_random_cards(map_event: MapEvent, count: int) -> void:
	if not map_event.char_stats or not map_event.char_stats.deck:
		return

	var upgradable := map_event.char_stats.deck.cards.filter(func(card: Card):
		return card.upgrade != null and not card.is_upgraded
	)
	if upgradable.is_empty():
		return

	var to_upgrade := min(count, upgradable.size()) as int
	for i in range(to_upgrade):
		if upgradable.size() == 0:
			break
		var pick := RNG.array_pick_random(upgradable) as Card
		pick.is_upgraded = true
		map_event.char_stats.deck.remove_card(pick)
		map_event.char_stats.deck.add_card(pick.upgrade.duplicate())
		upgradable.erase(pick)
