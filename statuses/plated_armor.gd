class_name PlatedArmorStatus
extends Status


func apply_status(owner: Node) -> void:
	if stacks > 0:
		var block_effect := BlockEffect.new()
		block_effect.amount = stacks
		block_effect.receiver_modifier_type = Modifier.Type.NO_MODIFIER
		block_effect.execute([owner])
	status_applied.emit(self)


func get_tooltip() -> String:
	return tooltip % stacks
