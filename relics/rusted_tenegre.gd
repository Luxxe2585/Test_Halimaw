# res://resources/relics/rusted_tenegre.gd
extends Relic

const vulnerable_status := preload("res://statuses/exposed.tres")

func initialize_relic(owner: RelicUI) -> void:
	Events.enemy_block_broken.connect(_on_enemy_block_broken.bind(owner))

func deactivate_relic(owner: RelicUI) -> void:
	Events.enemy_block_broken.disconnect(_on_enemy_block_broken)

func _on_enemy_block_broken(enemy: Enemy, owner: RelicUI) -> void:
	# Apply 2 Vulnerable to the enemy
	var exposed = vulnerable_status.duplicate()
	var status_effect := StatusEffect.new()
	exposed.duration = 2
	status_effect.status = exposed
	status_effect.execute([enemy])
	owner.flash()
