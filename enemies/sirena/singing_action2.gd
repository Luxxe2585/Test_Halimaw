extends  EnemyAction

const DAZED = preload("res://common_cards/curses/dazed.tres")
const EXPOSED = preload("res://statuses/exposed.tres")


func is_performable() -> bool:
	if not enemy:
		return false
		
	return (enemy.stats.sequence_order % 2) == 1


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var player := target as Player
	if not player:
		return
	
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var status_effect := StatusEffect.new()
	var target_array: Array[Node] = [target]
	var exposed := EXPOSED.duplicate()
	exposed.duration = 1
	status_effect.status = exposed
	
	status_effect.sound = sound
	
	enemy.stats.sequence_order += 1
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_callback(player.stats.discard.add_card.bind(DAZED.duplicate()))
	tween.tween_callback(player.stats.discard.add_card.bind(DAZED.duplicate()))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	SFXPlayer.play(sound)
	
	tween.finished.connect(
		func(): 
			Events.enemy_action_completed.emit(enemy)
	)
