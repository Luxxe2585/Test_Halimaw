class_name DiscardRandomEffect
extends Effect

var amount := 1

var card_target: CardUI  

#need to create a scene that lets the player select a card to discard
func execute(targets: Array[Node]) -> void:
	if targets.is_empty():
		return
		
	var player_handler := targets[0].get_tree().get_first_node_in_group("player_handler") as PlayerHandler
	
	if not player_handler:
		return
	
	var hand_randomized := player_handler.hand.get_children().duplicate()
	RNG.array_shuffle(hand_randomized)
	var cards := hand_randomized.slice(0, min(amount, hand_randomized.size()))
	
	for card_ui in cards:
		player_handler.discard_card(card_ui)
