extends EnemyAction

const WEAK_STATUS := preload("res://statuses/weak.tres")
const FRAIL_STATUS := preload("res://statuses/frail.tres")
const INJURY_CARD := preload("res://common_cards/curses/injury.tres")
const CLUMSY_CARD := preload("res://common_cards/curses/clumsy.tres")

@export var weak_stacks := 2
@export var frail_stacks := 2


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var player := target as Player
	if not player:
		return
	
	var weak_effect := StatusEffect.new()
	var weak_status := WEAK_STATUS.duplicate()
	weak_status.stacks = weak_stacks
	weak_effect.status = weak_status
	weak_effect.execute([target])
	
	var frail_effect := StatusEffect.new()
	var frail_status := FRAIL_STATUS.duplicate()
	frail_status.stacks = frail_stacks
	frail_effect.status = frail_status
	frail_effect.execute([target])
	
	player.stats.draw_pile.add_card(INJURY_CARD.duplicate())
	
	player.stats.discard.add_card(CLUMSY_CARD.duplicate())
	player.stats.discard.add_card(CLUMSY_CARD.duplicate())
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
