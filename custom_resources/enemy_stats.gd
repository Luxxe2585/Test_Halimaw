class_name  EnemyStats
extends Stats

@export var ai: PackedScene
@export var name: String
@export var spawn_statuses: Array[Status]
@export var min_max_hp: int
@export var max_max_hp: int

var enemy_ref: WeakRef

var is_readied := false:
	set(value):
		is_readied = value
		stats_changed.emit()

var sequence_order := 1:
	set(value):
		sequence_order = value
		stats_changed.emit()

var was_damaged_last_turn: bool = false

func take_damage(damage: int, damage_reduction: int = 0) -> void:
	var initial_health = health
	super.take_damage(damage, damage_reduction)
	
	# Emit with enemy reference if available
	if enemy_ref and enemy_ref.get_ref():
		Events.enemy_damage_taken.emit(enemy_ref.get_ref())
	else:
		Events.enemy_damage_taken.emit()
	
	# Only emit if health actually decreased
	if initial_health > health:
		Events.enemy_health_loss.emit()


func create_instance() -> Resource:
	var instance: EnemyStats = self.duplicate()
	instance.max_health = RNG.instance.randi_range(min_max_hp, max_max_hp)
	instance.health = instance.max_health
	instance.block = 0
	return instance


func set_enemy_reference(enemy: Node) -> void:
	enemy_ref = weakref(enemy)
