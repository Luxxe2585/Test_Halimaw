extends  EnemyAction

const EXPOSED_STATUS := preload("res://statuses/entangled.tres")



func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var target_array: Array[Node] = [target]
	
	
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = 1
	status_effect.status = exposed
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
	
