class_name ProfileManager
extends Resource

const PROFILE_SAVE_PATH := "user://profiles.tres"

@export var profiles: Array[Profile] = []
@export var current_profile_index: int = -1


func _init():
	if profiles.is_empty():
		for i in range(3):
			profiles.append(Profile.new())

func save_profiles() -> void:
	var err := ResourceSaver.save(self, PROFILE_SAVE_PATH)
	assert(err == OK, "Couldn't save profiles!")

static func load_profiles() -> ProfileManager:
	if FileAccess.file_exists(PROFILE_SAVE_PATH):
		var loaded = ResourceLoader.load(PROFILE_SAVE_PATH)

		if loaded is ProfileManager:
			return loaded
		else:
			push_error("profiles.tres exists but isn't a ProfileManager. Resetting...")
			return ProfileManager.new()
	else:

		return ProfileManager.new()

func get_current_profile() -> Profile:
	if current_profile_index >= 0 and current_profile_index < profiles.size():
		return profiles[current_profile_index]
	return null
