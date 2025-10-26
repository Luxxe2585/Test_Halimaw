extends Control

@export var scroll_speed: float = 40.0
@export var start_offset: float = 100.0
@export var end_offset: float = 100.0
@export var main_menu_scene: String = "res://Scenes/ui/main_menu.tscn"

@onready var scroll_container: ScrollContainer = $ScrollContainer
@onready var vbox: VBoxContainer = $ScrollContainer/VBoxContainer
@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer

var start_y: float
var end_y: float
var is_scrolling: bool = true

func _ready() -> void:
	get_tree().paused = false
	if audio_player:
		audio_player.play()

	# Get total height of VBox content
	await get_tree().process_frame  # ensures layout is updated
	var vbox_height = vbox.size.y
	var screen_height = get_viewport_rect().size.y

	# Initial and final Y offsets
	start_y = screen_height + start_offset
	end_y = -vbox_height - end_offset

	# Position VBox below the screen
	vbox.position = Vector2(
		(scroll_container.size.x - vbox.size.x) / 2,
		start_y
	)

func _process(delta: float) -> void:
	if not is_scrolling:
		return

	vbox.position.y -= scroll_speed * delta

	if vbox.position.y <= end_y:
		is_scrolling = false
		_fade_and_return()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if audio_player:
			audio_player.stop()
		get_tree().change_scene_to_file(main_menu_scene)

func _fade_and_return() -> void:
	if audio_player:
		audio_player.stop()
	get_tree().change_scene_to_file(main_menu_scene)
