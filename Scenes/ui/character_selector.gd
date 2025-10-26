#characterselect
extends Control

const RUN_SCENE := preload("res://Scenes/run/run.tscn")
const INTRO_STORY_SCENE := preload("res://Scenes/story/story_scene.tscn")

const KUDAMAN_STATS := preload("res://characters/kudaman/kudaman.tres")
const DATU_STATS := preload("res://characters/datuputi/datuputi.tres")
const BROTHERS_STATS := preload("res://characters/brothers/brothers.tres")

@export var main_menu_scene: String = "res://Scenes/ui/main_menu.tscn"
@export var run_startup: RunStartup

@onready var title: Label = %Title
@onready var description: Label = %Description
@onready var character_portrait: TextureRect = %CharacterPortrait
@onready var start_button: Button = $CanvasLayer2/StartButton

var current_character: CharacterStats : set = set_current_character


func _ready() -> void:
	set_current_character(KUDAMAN_STATS)


func set_current_character(new_character: CharacterStats) -> void:
	current_character = new_character
	title.text = current_character.character_name
	description.text = current_character.description
	character_portrait.texture = current_character.portrait


func _on_start_button_pressed() -> void:
	print("Start new run with %s" % current_character.character_name)
	run_startup.type = RunStartup.Type.NEW_RUN
	run_startup.picked_character = current_character

	var story_scene = INTRO_STORY_SCENE.instantiate()
	story_scene.run_startup = run_startup
	story_scene.run_scene = RUN_SCENE

	var tree = get_tree()
	tree.root.add_child(story_scene)
	tree.current_scene.call_deferred("free")  # free after this function finishes
	tree.current_scene = story_scene


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().change_scene_to_file(main_menu_scene)


func _on_kudaman_button_pressed() -> void:
	current_character = KUDAMAN_STATS
	start_button.disabled = false
	start_button.text = "Start"


func _on_datu_puti_button_pressed() -> void:
	current_character = DATU_STATS
	start_button.disabled = true
	start_button.text = "Locked"
	

func _on_brothers_button_pressed() -> void:
	current_character = BROTHERS_STATS
	start_button.disabled = true
	start_button.text = "Locked"


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file(main_menu_scene)
