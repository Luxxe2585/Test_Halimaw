extends EnemyAction

const EXPOSED_STATUS = preload("res://statuses/exposed.tres")

@export var ex_stacks := 2
@export var damage := 20

func is_performable() -> bool:
	if not enemy:
		return false
	
	var health_percentage = float(enemy.stats.health) / enemy.stats.max_health
	return health_percentage <= 0.4


func perform_action() -> void:
	if not enemy:
		return
	
	var status_effect := StatusEffect.new()
	var strength := EXPOSED_STATUS.duplicate()
	strength.stacks = ex_stacks
	status_effect.status = strength
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var damage_effect := DamageEffect.new()
	var target_array: Array[Node] = [target]
	var modified_dmg := enemy.modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = modified_dmg
	damage_effect.sound = sound
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_dmg
