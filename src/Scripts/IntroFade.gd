extends ColorRect

func _ready() -> void:
	# Fade in over 350 milliseconds
	await get_tree().process_frame
	visible = true

	await get_tree().create_timer(0.25).timeout
	await create_tween().tween_property(self, "color:a", 0, 0.35) \
		.set_trans(Tween.TRANS_CUBIC) \
		.set_ease(Tween.EASE_OUT).finished

	# Allow mouse events to pass through
	mouse_filter = Control.MOUSE_FILTER_IGNORE
