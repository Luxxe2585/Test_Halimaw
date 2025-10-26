class_name ProfileSelect
extends Control

signal profile_selected(profile: Profile)

@onready var slot_buttons: Array[Button] = [
	%ProfileSlot1,
	%ProfileSlot2,
	%ProfileSlot3
]
@onready var delete_buttons: Array[Button] = [
	%DeleteSlot1,
	%DeleteSlot2,
	%DeleteSlot3
]

@onready var panels: Array[Panel] = [
	%Panel,
	%Panel2,
	%Panel3
]

@onready var username_input: LineEdit = %UsernameInput
@onready var confirm_button: Button = %ConfirmUsername
@onready var back_button: Button = %BackToMenu
@onready var delete_confirm: ConfirmationDialog = %DeleteConfirmDialog

var profile_manager: ProfileManager
var selected_slot: int = -1
var pending_delete_index: int = -1


func _ready():
	profile_manager = ProfileManager.load_profiles()
	_update_slots()
	username_input.visible = false
	confirm_button.visible = false

	# Connect slot and delete buttons
	for i in range(slot_buttons.size()):
		slot_buttons[i].pressed.connect(_on_slot_pressed.bind(i))
		delete_buttons[i].pressed.connect(_on_delete_pressed.bind(i))

	confirm_button.pressed.connect(_on_confirm_pressed)
	back_button.pressed.connect(_on_back_pressed)
	delete_confirm.confirmed.connect(_on_delete_confirmed)


func _update_slots():
	var has_profile := false

	for i in range(slot_buttons.size()):
		var profile = profile_manager.profiles[i]
		if profile.username == "":
			slot_buttons[i].text = "Empty Slot %d" % (i + 1)
			panels[i].modulate = Color(1, 1, 1)
			delete_buttons[i].disabled = true
		else:
			slot_buttons[i].text = "%s" % profile.username
			panels[i].modulate = Color(1, 1, 0.25)
			delete_buttons[i].disabled = false
			has_profile = true

	# Disable back button if no profiles exist
	back_button.disabled = not has_profile


func _on_slot_pressed(index: int):
	selected_slot = index
	var profile = profile_manager.profiles[index]

	if profile.username == "":
		# New profile creation
		username_input.visible = true
		confirm_button.visible = true
		username_input.text = ""
		username_input.grab_focus()
	else:
		# Switch to existing profile
		profile_manager.current_profile_index = index
		profile_manager.save_profiles()
		emit_signal("profile_selected", profile)
		queue_free()


func _on_confirm_pressed():
	if selected_slot == -1:
		return

	var new_name = username_input.text.strip_edges()
	if new_name == "":
		return # don’t allow empty usernames

	var profile = profile_manager.profiles[selected_slot]
	profile.username = new_name
	profile_manager.current_profile_index = selected_slot
	profile_manager.save_profiles()
	
	emit_signal("profile_selected", profile)
	queue_free()


func _on_delete_pressed(index: int):
	var profile = profile_manager.profiles[index]
	if profile.username == "":
		return # nothing to delete

	pending_delete_index = index
	delete_confirm.dialog_text = "Are you sure you want to delete profile \"%s\"?" % profile.username
	delete_confirm.popup_centered()


func _on_delete_confirmed():
	if pending_delete_index == -1:
		return

	var profile = profile_manager.profiles[pending_delete_index]
	profile.username = ""
	profile.save_data = null
	profile.is_there_current_run = false

	if profile_manager.current_profile_index == pending_delete_index:
		profile_manager.current_profile_index = -1

	profile_manager.save_profiles()
	_update_slots()

	# If no profiles left, auto-open creation input
	if back_button.disabled:
		selected_slot = 0
		username_input.visible = true
		confirm_button.visible = true
		username_input.text = ""
		username_input.grab_focus()

	pending_delete_index = -1


func _on_back_pressed():
	if back_button.disabled:
		return # blocked, can't exit without profile
	queue_free()
