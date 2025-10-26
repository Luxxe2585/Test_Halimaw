# res://resources/relics/turtle_shell.gd
extends Relic

const intangible_status := preload("res://statuses/intangible.tres")

var turn_count := 0

func initialize_relic(owner: RelicUI) -> void:
	Events.player_turn_started.connect(_on_player_turn_started.bind(owner))

func deactivate_relic(owner: RelicUI) -> void:
	Events.player_turn_started.disconnect(_on_player_turn_started)

func _on_player_turn_started(owner: RelicUI) -> void:
	turn_count += 1
	if turn_count % 6 == 0:
		var player := owner.get_tree().get_first_node_in_group("player") as Player
		if player:
			var intangible = intangible_status.duplicate()
			var status_effect := StatusEffect.new()
			intangible.duration = 1
			status_effect.status = intangible
			status_effect.execute([player])
			
			owner.flash()
