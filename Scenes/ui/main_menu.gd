class_name MainMenu
extends Control

const CHAR_SELECTOR_SCENE := preload("res://Scenes/ui/character_selector.tscn")
const RUN_SCENE = preload("res://Scenes/run/run.tscn")
const PROFILE_SCENE = preload("res://Scenes/profile/profile_select.tscn")
const CREDITS_SCENE = preload("res://Scenes/credits/credits.tscn")

@export var run_startup: RunStartup

@onready var continue_button: Button = %Continue
@onready var welcome_label: Label = %WelcomeLabel

var profile_manager: ProfileManager

func _ready() -> void:
	get_tree().paused = false
	
	profile_manager = ProfileManager.load_profiles()
	var profile = profile_manager.get_current_profile()
	
	if profile and profile.username != "":
		welcome_label.text = "Welcome back, %s" % profile.username
		continue_button.disabled = not profile.is_there_current_run
	else:
		_open_profile_select()


func _on_continue_pressed() -> void:
	run_startup.type = RunStartup.Type.CONTINUED_RUN
	get_tree().change_scene_to_packed(RUN_SCENE)


func _on_new_run_pressed() -> void:
	get_tree().change_scene_to_packed(CHAR_SELECTOR_SCENE)


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_packed(CREDITS_SCENE)


func _on_exit_pressed() -> void:
	get_tree().quit()
	

func _on_profile_change_pressed() -> void:
	_open_profile_select()


func _open_profile_select() -> void:
	if get_node_or_null("ProfileSelect") != null:
		return

	var profile_scene = PROFILE_SCENE.instantiate()
	profile_scene.name = "ProfileSelect"
	profile_scene.profile_selected.connect(_on_profile_selected)
	add_child(profile_scene)

func _on_profile_selected(profile: Profile) -> void:
	welcome_label.text = "Welcome back, %s" % profile.username
	continue_button.disabled = not profile.is_there_current_run
