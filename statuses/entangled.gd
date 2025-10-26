class_name EntangledStatus
extends Status

func get_tooltip() -> String:
	return tooltip % duration

func initialize_status(target: Node) -> void:
	pass

func apply_status(target: Node) -> void:
	if target is Player:
		duration -= 1
		status_applied.emit(self)
