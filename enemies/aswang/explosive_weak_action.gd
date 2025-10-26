extends  EnemyAction

const WEAK_STATUS := preload("res://statuses/weak.tres")

@export var damage := 15
var random_range_min := 2
var random_range_max := 4

func is_performable() -> bool:
	if not enemy:
		return false
		
	var random = randi_range(random_range_min, random_range_max)
	return (enemy.stats.sequence_order % random) == 0


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var damage_effect := DamageEffect.new()
	var target_array: Array[Node] = [target]
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = final_damage
	damage_effect.sound = sound
	
	var status_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.duration = 1
	status_effect.status = weak
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
			enemy.stats.take_damage(100)
	)
	

func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_dmg
