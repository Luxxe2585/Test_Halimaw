extends  EnemyAction

const regret = preload("res://common_cards/curses/regret.tres")
const injury = preload("res://common_cards/curses/injury.tres")
const EXPOSED_STATUS = preload("res://statuses/exposed.tres")

@export var damage := 27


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
	var modified_dmg := enemy.modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = modified_dmg
	damage_effect.sound = sound
	
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = 2
	status_effect.status = exposed
	
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_callback(player.stats.draw_pile.add_card.bind(regret.duplicate()))
	tween.tween_callback(player.stats.draw_pile.add_card.bind(injury.duplicate()))
	tween.tween_interval(0.15)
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
	intent.current_text = intent.base_text % final_dmg 
