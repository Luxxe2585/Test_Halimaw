extends EnemyAction

const DEFENSE_STATUS := preload("res://statuses/defense.tres")
const WEAK_STATUS := preload("res://statuses/weak.tres")
const STRENGTH_STATUS := preload("res://statuses/strength.tres")

@export var defense_stacks := -1
@export var weak_stacks := 2
@export var strength_stacks := -1



func perform_action() -> void:
	if not enemy or not target:
		return
	
	var defense_effect := StatusEffect.new()
	var defense_status := DEFENSE_STATUS.duplicate()
	defense_status.stacks = defense_stacks
	defense_effect.status = defense_status
	
	var weak_effect := StatusEffect.new()
	var weak_status := WEAK_STATUS.duplicate()
	weak_status.stacks = weak_stacks
	weak_effect.status = weak_status
	
	var strength_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	strength_effect.status = strength
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var target_array: Array[Node] = [target]
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(strength_effect.execute.bind(target_array))
	tween.tween_callback(defense_effect.execute.bind(target_array))
	tween.tween_callback(weak_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
