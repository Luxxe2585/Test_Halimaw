extends EnemyAction

const UMBRAL_STATUS := preload("res://statuses/umbral_aura.tres")

@export var block := 15

func is_performable() -> bool:
	if enemy.stats.sequence_order == 1:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var umbral_effect := StatusEffect.new()
	var umbral_status := UMBRAL_STATUS.duplicate()
	umbral_status.stacks = 1
	umbral_effect.status = umbral_status
	umbral_effect.execute([enemy])
	
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute([enemy])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
