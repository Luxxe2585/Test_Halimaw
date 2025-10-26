extends EnemyAction

@export var damage := 15
@export var exposed_duration := 2
@export var hp_threshold := 85

const EXPOSED_STATUS = preload("res://statuses/exposed.tres")

var can_use_heavy_slam := false:
	set(value):
		can_use_heavy_slam = value
		# Update intent when this value changes
		if enemy:
			enemy.update_intent()


func is_performable() -> bool:
	if not enemy:
		return false
	
	return can_use_heavy_slam


func  perform_action() -> void:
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
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = exposed_duration
	status_effect.status = exposed
	

	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	can_use_heavy_slam = false
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)

func _on_damage_taken(target: Node) -> void:
	if not enemy or not target:
		return
	
	can_use_heavy_slam = true


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modifier_handler = enemy.modifier_handler
	var final_damage = modifier_handler.get_modified_value(damage, Modifier.Type.DMG_DEALT)
	
	var modified_dmg := player.modifier_handler.get_modified_value(final_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_dmg
