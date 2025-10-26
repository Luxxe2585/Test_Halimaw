class_name EventSystem
extends Node

@export var base_event_pool: GameEventPool
var event_pool: GameEventPool
var queued_quiz_events: Array[Resource] = []
var in_quiz_sequence: bool = false


signal boss_event_finished

var FOREST_BOSS_EVENT := preload("res://Scenes/events/event_resources/forest_boss_event.tres") as GameEvent
var WETLANDS_BOSS_EVENT := preload("res://Scenes/events/event_resources/wetlands_boss_event.tres") as GameEvent
var SARAGNAYAN_EVENT := preload("res://Scenes/events/event_resources/saragnayan_event.tres") as GameEvent

#Add this to events that start battles
#Run.current_battle_source = "event"

func _ready() -> void:
	event_pool = base_event_pool.duplicate(true)

func trigger_post_battle_event() -> void:
	var event := event_pool.get_random_event()
	if event:
		_show_event_scene(event)
	else:
		# no more events left, just continue back to map
		Events.map_event_exited.emit()

func _show_event_scene(event: GameEvent) -> MapEvent:
	print("DEBUG: Showing event:", event.event_title)
	var event_scene := preload("res://Scenes/map_event/map_event.tscn").instantiate() as MapEvent
	var run := get_tree().root.get_node("Run") as Run
	event_scene.char_stats = run.character
	event_scene.run_stats = run.stats
	event_scene.relics = run.relic_handler

	# If it's a quiz event, mark it
	if event is QuizEvent:
		event_scene.is_quiz_event = true

	# Remove any existing UI in the current view so the event is on top and interactive
	for child in run.current_view.get_children():
		child.queue_free()

	# Add the event scene to the current view, make it fill the area, and hide the map behind it
	run.current_view.add_child(event_scene)
	event_scene.set_anchors_preset(Control.PRESET_FULL_RECT)
	run.map.hide_map()

	# Setup after it's in the tree (deferred to be safe)
	event_scene.call_deferred("setup_from_resource", event)
	event_scene.event_completed.connect(func(): _on_event_completed(event))

	return event_scene



func _show_quiz_event_scene(event: GameEvent) -> MapEvent:
	print("DEBUG: Showing QUIZ event:", event.event_title)
	var event_scene := preload("res://Scenes/map_event/map_event.tscn").instantiate() as MapEvent
	var run := get_tree().root.get_node("Run") as Run
	event_scene.char_stats = run.character
	event_scene.run_stats = run.stats
	event_scene.relics = run.relic_handler
	event_scene.is_quiz_event = true
	
	for child in run.current_view.get_children():
		child.queue_free()

	run.current_view.add_child(event_scene)
	event_scene.set_anchors_preset(Control.PRESET_FULL_RECT)
	run.map.hide_map() 

	event_scene.call_deferred("setup_from_resource", event)
	event_scene.event_completed.connect(func(): _on_event_completed(event))

	return event_scene



func _on_event_completed(event: GameEvent) -> void:
	if event.quiz_event:
		if not queued_quiz_events.has(event.quiz_event):
			queued_quiz_events.append(event.quiz_event)
		else:
			print("DEBUG: Skipped duplicate quiz event:", event.quiz_event.event_title)
	
	
	if not in_quiz_sequence:
		Events.map_event_exited.emit()
	else:
		print("DEBUG: in quiz sequence — not exiting to map here.")

func trigger_quiz_event_sequence() -> void:
	# Always start with intro event
	var intro := QuizIntroEvent.new()
	intro.event_title = "Test of Wisdom"
	intro.event_text = "You were following the tracks of the powerful monster terrorizing the nearby villages when suddenly you are plunged imto a seemingly infinite darkness."
	#replaceevent pic with darkness
	intro.event_picture = preload("res://assets/Events/quiz_intro.png")
	print("DEBUG: Triggering quiz intro event:", intro.event_title)
	_show_quiz_event_scene(intro)

func start_quiz_sequence() -> void:
	if queued_quiz_events.is_empty():
		print("DEBUG: start_quiz_sequence called but queue empty -> returning to map")
		Events.map_event_exited.emit()
		return
	
	in_quiz_sequence = true
	queued_quiz_events.shuffle()
	_next_quiz()
	
func _next_quiz() -> void:
	var run := get_tree().root.get_node("Run") as Run
	
	if queued_quiz_events.is_empty():
		in_quiz_sequence = false
		print("DEBUG: Quiz sequence finished, returning to map")
		Events.map_event_exited.emit()
		return
	
	var quiz: Resource = queued_quiz_events.pop_front()
	print("DEBUG: Loading quiz event:", quiz.event_title)
	
	for child in run.current_view.get_children():
		child.queue_free()
	
	var map_event := _show_event_scene(quiz)
	map_event.is_quiz_event = true
	map_event.event_completed.connect(_next_quiz, CONNECT_ONE_SHOT)


func trigger_boss_event(level: int) -> void:
	var boss_event: GameEvent
	
	match level:
		1:
			boss_event = FOREST_BOSS_EVENT
		2:
			boss_event = WETLANDS_BOSS_EVENT
		3:
			boss_event = SARAGNAYAN_EVENT
		_:
			print("No boss event for this level.")
			emit_signal("boss_event_finished")
			return
	
	var event_scene := _show_event_scene(boss_event)
	event_scene.event_completed.connect(func():
		print("DEBUG: Boss event finished for level", level)
		emit_signal("boss_event_finished")
	)
