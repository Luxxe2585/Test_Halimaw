extends EnemyAction

@export var base_damage := 1
@export var hits := 4


func is_performable() -> bool:
	if not enemy:
		return false
	
	return enemy.stats.is_readied


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	
	tween.tween_property(enemy, "global_position", end, 0.3)
	
	for i in range(hits):
		var damage_effect := DamageEffect.new()
		var modifier_handler = enemy.modifier_handler
		var final_damage = modifier_handler.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
		
		damage_effect.amount = final_damage
		damage_effect.sound = sound
		
		tween.tween_callback(damage_effect.execute.bind([target]))
		tween.tween_interval(0.1)
	
	tween.tween_property(enemy, "global_position", start, 0.3)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_dmg
