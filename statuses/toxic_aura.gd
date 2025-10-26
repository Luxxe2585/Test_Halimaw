class_name ToxicAuraStatus
extends Status

const POISON_STATUS = preload("res://statuses/poison.tres")


func apply_status(target: Node) -> void:
	var status_effect := StatusEffect.new()
	var poison := POISON_STATUS.duplicate()
	poison.stacks = stacks
	status_effect.status = poison
	
	var tree := target.get_tree()
	var players = tree.get_nodes_in_group("player")
	if players.size() > 0:
		status_effect.execute([players[0]])
	
	status_applied.emit(self)

func get_tooltip() -> String:
	return tooltip % stacks
