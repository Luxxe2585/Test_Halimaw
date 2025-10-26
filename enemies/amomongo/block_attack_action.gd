extends EnemyAction

@export var base_damage := 12
@export var base_block := 15



func perform_action() -> void:
	if not enemy or not target:
		return
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var damage_effect := DamageEffect.new()
	var target_array: Array[Node] = [target]
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = final_damage
	damage_effect.sound = sound
	
	var block_effect := BlockEffect.new()
	block_effect.amount = base_block
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(block_effect.execute.bind([enemy]))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			var block_gain = enemy.get_modified_block_gain(base_block)
			enemy.stats.block += block_gain
			
			Events.enemy_action_completed.emit(enemy)
	)


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	var block_gain = enemy.get_modified_block_gain(base_block)
	
	intent.current_text = intent.base_text % modified_dmg
