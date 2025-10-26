extends  EnemyAction

const DEFENSE_STATUS := preload("res://statuses/defense.tres")

@export var defense_stacks := -2
@export var damage := 11


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT * 32
	var damage_effect := DamageEffect.new()
	var block_effect := BlockEffect.new()
	var target_array: Array[Node] = [target]
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = final_damage
	damage_effect.sound = sound
	block_effect.amount = -400
	
	var defense_effect := StatusEffect.new()
	var defense_status := DEFENSE_STATUS.duplicate()
	defense_status.stacks = defense_stacks
	defense_effect.status = defense_status
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(block_effect.execute.bind(target_array))
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(defense_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
	

func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_dmg
