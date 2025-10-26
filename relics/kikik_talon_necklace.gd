
extends Relic

func initialize_relic(owner: RelicUI) -> void:
	pass

func activate_relic(owner: RelicUI) -> void:
	owner.flash()
