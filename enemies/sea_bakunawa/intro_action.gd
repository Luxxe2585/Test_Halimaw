extends EnemyAction

const TOXIC_STATUS := preload("res://statuses/toxic_aura.tres")
const DEFENSE_STATUS := preload("res://statuses/defense.tres")

@export var block := 13
@export var poison_stacks := 6

func is_performable() -> bool:
	if enemy.stats.sequence_order == 1:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var toxic_effect := StatusEffect.new()
	var toxic_status := TOXIC_STATUS.duplicate()
	toxic_status.stacks = poison_stacks
	toxic_effect.status = toxic_status
	toxic_effect.execute([enemy])
	
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute([enemy])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
