extends  EnemyAction


@export var damage := 9
@export var base_multihit := 2
var multihit := 0


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var player := target as Player
	if not player:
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
	
	var turn_modif := int(floor(enemy.stats.sequence_order / 2))
	multihit = base_multihit + turn_modif
	
	enemy.stats.sequence_order += 1
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	
	for i in range(multihit):
		tween.tween_callback(damage_effect.execute.bind(target_array))
		SFXPlayer.play(sound)
		# small delay between hits except after the last one
		if i < multihit - 1:
			tween.tween_interval(0.35)

	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	
	SFXPlayer.play(sound)
	
	tween.finished.connect(
		func(): 
			Events.enemy_action_completed.emit(enemy)
	)


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modified_dmg := player.modifier_handler.get_modified_value(damage, Modifier.Type.DMG_TAKEN)
	var final_dmg := enemy.modifier_handler.get_modified_value(modified_dmg, Modifier.Type.DMG_DEALT)
	intent.current_text = intent.base_text % [final_dmg, multihit]
