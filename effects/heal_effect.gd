class_name HealEffect
extends Effect

var amount := 0
const music = preload("res://assets/sfx/healing-magic.mp3") 

func execute(targets: Array[Node]) -> void:
	for target in targets:
		if not target:
			continue
		if target is Enemy or target is Player:
			var final_heal_amount = amount
			
			# Check for Kikik Talon Necklace relic (healing 50% more effective)
			var relic_handler = targets[0].get_tree().get_first_node_in_group("relic_handler") as RelicHandler
			if relic_handler and relic_handler.has_relic("kikik_talon_necklace"):
				final_heal_amount = ceil(amount * 1.5)
			
			target.stats.heal(final_heal_amount)
			sound = music
