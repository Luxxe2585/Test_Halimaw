# res://resources/relics/severed_lizard_tail.gd
extends Relic

var used := false

func initialize_relic(owner: RelicUI) -> void:
	Events.player_died.connect(_on_player_died.bind(owner))

func deactivate_relic(owner: RelicUI) -> void:
	Events.player_died.disconnect(_on_player_died)

func _on_player_died(owner: RelicUI) -> void:
	if used:
		return
	
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		used = true
		player.stats.health = player.stats.max_health / 2
		# Prevent death by re-adding the player to the tree if needed
		owner.flash()
		owner.modulate = Color(0.5, 0.5, 0.5, 1.0)
