extends EnemyAction

const EXPOSED_STATUS := preload("res://statuses/exposed.tres")
const WEAK_STATUS := preload("res://statuses/weak.tres")

@export var exposed_stacks := 2
@export var weak_stacks := 2


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var exposed_effect := StatusEffect.new()
	var exposed_status := EXPOSED_STATUS.duplicate()
	exposed_status.stacks = exposed_stacks
	exposed_effect.status = exposed_status
	exposed_effect.execute([target])
	
	var weak_effect := StatusEffect.new()
	var weak_status := WEAK_STATUS.duplicate()
	weak_status.stacks = weak_stacks
	weak_effect.status = weak_status
	weak_effect.execute([target])
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
