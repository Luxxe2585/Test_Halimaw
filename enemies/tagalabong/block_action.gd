extends EnemyAction

@export var base_block := 15



func perform_action() -> void:
	if not enemy or not target:
		return
	

	
	var block_effect := BlockEffect.new()
	block_effect.amount = base_block
	Events.enemy_action_completed.emit(enemy)
