# iron_blooded_card.gd
extends Card


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	for target in targets:
			var status_handler = target.status_handler
			var regen_status = status_handler._get_status("regen")
			
			if regen_status:
				var block_effect := BlockEffect.new()
				var regen_amount = regen_status.duration
				block_effect.amount = regen_amount
				block_effect.sound = sound
				block_effect.execute([target])
				
				# Halve regen stacks
				regen_status.duration = max(1, regen_status.duration / 2)
				regen_status.status_changed.emit()
