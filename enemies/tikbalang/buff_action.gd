extends EnemyAction

const STRENGTH_STATUS := preload("res://statuses/strength.tres")

@export var strength_stacks:= 2

func perform_action() -> void:
	if not enemy:
		return

	var enemy_handler := get_tree().get_first_node_in_group("enemy_handler")
	if not enemy_handler:
		return

	var allies := enemy_handler.get_children()
	if allies.is_empty():
		Events.enemy_action_completed.emit(enemy)
		return
	
	var target_ally: Enemy = allies.pick_random()
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	
	strength.stacks = strength_stacks
	status_effect.sound = sound
	status_effect.status = strength
	status_effect.execute([target_ally])

	get_tree().create_timer(0.6).timeout.connect(
		func(): Events.enemy_action_completed.emit(enemy)
	)
