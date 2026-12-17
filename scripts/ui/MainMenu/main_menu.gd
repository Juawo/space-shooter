extends Control

@onready var background_tap_area: Button = $BackgroundTapArea
var showing: bool = false

func hideMainMenu():
	background_tap_area.disabled = true
	showing = false
	self.visible = false
	
func showMainMenu():
	self.visible = true
	showing = true
	background_tap_area.disabled = false

func _on_background_tap_area_pressed() -> void:
	if is_visible_in_tree():
		GameEvents.game_requested.emit()
