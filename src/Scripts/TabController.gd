extends ColorRect

@export var selectedColor: Color = Color(0, 1, 1, 1)
@export var normalColor: Color = Color(0.75, 0.75, 0.75, 1)

@onready var panelTabsBar: HBoxContainer = $"../PanelTabsBar"
var previousTab: Button

func _ready() -> void:
	await get_tree().process_frame

	# Update the tabs state when the viewport is resized
	get_viewport().size_changed.connect(
		func():
			# Wait 2 frames for containers to be realigned
			await get_tree().process_frame
			await get_tree().process_frame
			if previousTab:
				UpdateTabsState(previousTab)
	)

	# Connect each button's pressed signal to UpdateTabsState
	for tab: Button in panelTabsBar.get_children():
		tab.pressed.connect(UpdateTabsState.bind(tab))

	# Update the UI to get a clean initial state
	UpdateTabsState($"../PanelTabsBar/LibraryButton")

func UpdateTabsState(currentTab: Button):
	# Move the selected tab color bar
	var tween = create_tween().set_parallel(true)
	tween.tween_property(self, "position", Vector2(currentTab.global_position.x, position.y), 0.125) \
		.set_trans(Tween.TRANS_CUBIC) \
		.set_ease(Tween.EASE_OUT)

	# Apply color transitions to the icons and labels
	tween.tween_property(currentTab, "modulate", selectedColor, 0.125) \
		.set_trans(Tween.TRANS_CUBIC) \
		.set_ease(Tween.EASE_OUT)

	if previousTab and currentTab != previousTab:
		tween.tween_property(previousTab, "modulate", normalColor, 0.125) \
			.set_trans(Tween.TRANS_CUBIC) \
			.set_ease(Tween.EASE_OUT)

	previousTab = currentTab
