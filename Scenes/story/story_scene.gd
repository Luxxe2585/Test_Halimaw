#story
extends Control

@export var story_slides: Array[StorySlide] = []
@export var run_startup: RunStartup
@export var run_scene: PackedScene

@onready var image_display: TextureRect = %StoryPicture
@onready var text_display: Label = %EventText

var current_slide_index := 0


func _ready() -> void:
	if story_slides.is_empty():
		push_error("No story slides assigned!")
		return
	_show_slide(0)


func _input(event: InputEvent) -> void:
	# Advance slides
	if event.is_action_pressed("click") or (event is InputEventMouseButton and event.pressed):
		_next_slide()

	# Skip the story with Esc
	if event.is_action_pressed("ui_cancel"):
		_skip_story()


func _show_slide(index: int) -> void:
	if index >= story_slides.size():
		_end_story()
		return

	var slide := story_slides[index]
	image_display.texture = slide.image
	text_display.text = slide.text


func _next_slide() -> void:
	current_slide_index += 1
	_show_slide(current_slide_index)


func _skip_story() -> void:
	print("Story skipped by player.")
	_end_story()


func _end_story() -> void:
	if not run_scene:
		push_error("No run_scene assigned!")
		return

	# Instantiate and pass data safely
	var run_instance = run_scene.instantiate()
	
	# Instead of has_variable, check using "in"
	if "run_startup" in run_instance:
		run_instance.run_startup = run_startup
	
	# Now set the new scene
	get_tree().root.add_child(run_instance)

	# Free the current scene
	get_tree().current_scene.queue_free()
	get_tree().current_scene = run_instance
