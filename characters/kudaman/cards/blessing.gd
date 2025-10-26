extends Card



func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	for target in targets:
		if target is Player:
			var status_handler = target.status_handler
			var regen_status = status_handler._get_status("regen")
			
			if regen_status:
				regen_status.duration *= 2
				regen_status.status_changed.emit()
