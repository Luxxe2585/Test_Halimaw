class_name UmbralStatus
extends Status

const MODIFIER := -0.25


func get_tooltip() -> String:
	return tooltip


func initialize_status(target: Node) -> void:
	assert(target.get("modifier_handler"), "No modifiers on %s" % target)
	
	var dmg_taken_modifier: Modifier = target.modifier_handler.get_modifier(Modifier.Type.DMG_TAKEN)
	assert(dmg_taken_modifier, "No dmg taken modifier on %s" % target)
	
	var umbral_modifier_value := dmg_taken_modifier.get_value("umbral")
	
	if not umbral_modifier_value:
		umbral_modifier_value = ModifierValue.create_new_modifier("umbral", ModifierValue.Type.PERCENT_BASED)
		umbral_modifier_value.percent_value = MODIFIER
		dmg_taken_modifier.add_new_value(umbral_modifier_value)
	
