extends EnemyAction

@export var block := 20
@export var strength_stacks := 2

const STRENGTH_STATUS := preload("res://statuses/strength.tres")

func perform_action() -> void:
	if not enemy or not target:
		return
	
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute([enemy])
	
	var enemy_handler := get_tree().get_first_node_in_group("enemy_handler")
	if not enemy_handler:
		return

	var allies := enemy_handler.get_children()
	if allies.is_empty():
		Events.enemy_action_completed.emit(enemy)
		return
	
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	
	strength.stacks = strength_stacks
	status_effect.sound = sound
	status_effect.status = strength
	status_effect.execute(allies)
	
	get_tree().create_timer(0.6, false).timeout.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
