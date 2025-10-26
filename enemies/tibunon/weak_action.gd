extends  EnemyAction

const WEAK_STATUS := preload("res://statuses/weak.tres")


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var target_array: Array[Node] = [target]
	var modifier_handler = enemy.modifier_handler

	
	var status_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.duration = 1
	status_effect.status = weak
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
	
