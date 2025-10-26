extends EnemyAction

const confusion_status = preload("res://statuses/confusion.tres")

var already_applied := false

func is_performable() -> bool:
	if not enemy or already_applied:
		return false
	

	var player_handler = get_tree().get_first_node_in_group("player_handler")
	if player_handler and player_handler.current_turn == 1:
		return true
	
	return false

func perform_action() -> void:
	if not enemy or not target:
		return
	
	var status_effect := StatusEffect.new()
	status_effect.status = confusion_status
	status_effect.sound = sound
	status_effect.execute([target])
	
	already_applied = true
	
	Events.enemy_action_completed.emit(enemy)
