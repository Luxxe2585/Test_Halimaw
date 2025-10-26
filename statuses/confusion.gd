class_name ConfusionStatus
extends Status

func initialize_status(target: Node) -> void:
	
	if not Events.player_hand_drawn.is_connected(_on_player_hand_drawn):
		Events.player_hand_drawn.connect(_on_player_hand_drawn)

func _on_player_hand_drawn() -> void:
	var scene_tree: SceneTree = Engine.get_main_loop()
	var player_handler = scene_tree.get_first_node_in_group("player_handler")
	if player_handler:
		for card_ui in player_handler.hand.get_children():
			card_ui.card.cost = RNG.instance.randi_range(0, 3)

func on_remove() -> void:
	# Disconnect from the event when status is removed
	if Events.player_hand_drawn.is_connected(_on_player_hand_drawn):
		Events.player_hand_drawn.disconnect(_on_player_hand_drawn)
