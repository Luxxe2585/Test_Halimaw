extends EnemyAction

@export var base_block := 35


func perform_action() -> void:
	if not enemy:
		return
	
	var block_effect := BlockEffect.new()
	block_effect.amount = base_block
	block_effect.sound = sound
	block_effect.execute([enemy])
	
	enemy.stats.sequence_order = 2
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
