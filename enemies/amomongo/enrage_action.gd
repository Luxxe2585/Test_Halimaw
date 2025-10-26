extends EnemyAction

const STRENGTH_STATUS = preload("res://statuses/strength.tres")

@export var strength_stacks := 10
var has_triggered := false


func is_performable() -> bool:
	if not enemy or has_triggered:
		return false
	
	var health_percentage = float(enemy.stats.health) / enemy.stats.max_health
	return health_percentage <= 0.25


func perform_action() -> void:
	if not enemy:
		return
	
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	status_effect.status = strength
	status_effect.execute([enemy])
	
	enemy.stats.is_readied = true
	
	has_triggered = true
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
