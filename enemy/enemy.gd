class_name Enemy
extends Area2D

const ARROW_OFFSET := 5
const WHITE_SPRITE_MATERIAL := preload("res://global/art/white_sprite_material.tres")
const UI_SPACING := 2

signal enemy_damage_taken(damaged_enemy: Node)
signal damage_taken

@export var stats: EnemyStats : set = set_enemy_stats

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var arrow: Sprite2D = $Arrow
@onready var stats_ui: StatsUI = $StatsUI 
@onready var intent_ui: IntentUI = $IntentUI 
@onready var status_handler: StatusHandler = $StatusHandler
@onready var modifier_handler: ModifierHandler = $ModifierHandler
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var monster_name: Label = %MonsterName

var enemy_action_picker: EnemyActionPicker
var current_action: EnemyAction : set = set_current_action
var enemy_name: String


func _ready() -> void:
	status_handler.status_owner = self


func set_current_action(value: EnemyAction) -> void:
	current_action = value
	update_intent()


func set_enemy_stats(value: EnemyStats) -> void:
	stats = value.create_instance()
	stats.set_enemy_reference(self)
	enemy_name = stats.name 
	
	if not stats.stats_changed.is_connected(update_stats):
		stats.stats_changed.connect(update_stats)
		stats.stats_changed.connect(update_action)
	
	if not stats.is_connected("died", Callable(self, "_on_stats_died")):
		stats.connect("died", Callable(self, "_on_stats_died"))
	
	update_enemy()
	

func setup_ai() -> void:
	if enemy_action_picker:
		enemy_action_picker.queue_free()
	
	var new_action_picker: EnemyActionPicker = stats.ai.instantiate()
	add_child(new_action_picker)
	enemy_action_picker = new_action_picker
	enemy_action_picker.enemy = self
	
	
	for action in enemy_action_picker.get_children():
		if action.has_method("_on_damage_taken"):
			if not is_connected("enemy_damage_taken", Callable(action, "_on_damage_taken")):
				connect("enemy_damage_taken", Callable(action, "_on_damage_taken"))


func update_stats() -> void:
	stats_ui.update_stats(stats)


func update_action() -> void:
	if not enemy_action_picker:
		return
	
	if not current_action:
		current_action = enemy_action_picker.get_action()
		update_intent()
		return
	
	var new_conditional_action := enemy_action_picker.get_first_conditional_action()
	if new_conditional_action and current_action != new_conditional_action:
		current_action = new_conditional_action
		update_intent()


func update_enemy() -> void:
	if not stats is Stats:
		return
	if not is_inside_tree():
		await ready
	
	sprite_2d.texture = stats.art
	var scaled_sprite_size = sprite_2d.get_rect().size * sprite_2d.scale
	arrow.position = Vector2.RIGHT * (sprite_2d.get_rect().size.x / 2 + ARROW_OFFSET)
	collision_shape.shape.size = scaled_sprite_size
	monster_name.text = stats.name
	
	setup_ai()
	update_stats()
	
	for s in stats.spawn_statuses:
		status_handler.add_status(s.duplicate())
	
	call_deferred("position_ui_elements")


func position_ui_elements() -> void:
	var sprite_size = sprite_2d.get_rect().size * sprite_2d.scale
	var sprite_top = -sprite_size.y / 2
	var sprite_bottom = sprite_size.y / 2
	
	if intent_ui:
		intent_ui.position.y = sprite_top - intent_ui.size.y - UI_SPACING
	
	if monster_name:
		# Calculate a floating offset so the name doesn't clip the sprite's head
		var name_offset := 2  # tweak this number to move it higher/lower
		monster_name.position = Vector2(0, sprite_bottom - name_offset)
		monster_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		monster_name.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		monster_name.pivot_offset = monster_name.size / 2
		monster_name.anchor_left = 0.5
		monster_name.anchor_right = 0.5
		monster_name.offset_left = -monster_name.size.x / 2
		monster_name.offset_right = monster_name.size.x / 2
	
	if stats_ui:
		stats_ui.position.y = sprite_bottom + UI_SPACING
		
		if status_handler:
			status_handler.position.y = stats_ui.position.y + 1 + stats_ui.size.y / 2


func update_intent() -> void:
	if current_action:
		current_action.update_intent_text()
		intent_ui.update_intent(current_action.intent)


func do_turn() -> void:
	stats.block = 0
	
	if not current_action:
		return
	
	current_action.perform_action()


func get_modified_block_gain(base_block: int) -> int:
	return modifier_handler.get_modified_value(base_block, Modifier.Type.BLOCK_GAINED)


func take_damage(damage: int, which_modifier: Modifier.Type) -> void:
	var initial_block = stats.block
	
	sprite_2d.material = WHITE_SPRITE_MATERIAL
	var modified_damage := modifier_handler.get_modified_value(damage, which_modifier)
	
	var intangible_status = status_handler._get_status("intangible")
	if intangible_status and modified_damage > 1:
		modified_damage = 1
	
	var damage_reduction := 0
	if status_handler:
		for status_ui in status_handler.get_children():
			var status = status_ui.status
			if status.id == "damage_reduction":
				damage_reduction += status.stacks
	
	
	var tween := create_tween()
	tween.tween_callback(Shaker.shake.bind(self, 16, 0.15))
	tween.tween_callback(stats.take_damage.bind(modified_damage, damage_reduction))
	tween.tween_interval(0.17)
	
	tween.finished.connect(
		func():
			sprite_2d.material = null
			damage_taken.emit(self)
			
			if initial_block > 0 and stats.block == 0 and modified_damage > 0:
				Events.enemy_block_broken.emit(self)
			
			if modified_damage > stats.block:
				var plated = status_handler._get_status("plated_armor")
				if plated:
					plated.stacks = max(0, plated.stacks - 1)
			
			# Notify actions that damage was taken
			if enemy_action_picker:
				for action in enemy_action_picker.get_children():
					if action.has_method("_on_damage_taken"):
						action._on_damage_taken(self)
			
	)


func _on_stats_died() -> void:
	Events.enemy_died.emit(self)
	if is_inside_tree():
		queue_free()


func _on_area_entered(_area: Area2D) -> void:
	arrow.show()


func _on_area_exited(_area: Area2D) -> void:
	arrow.hide()
