@tool
extends Control

@onready var bar_container: MarginContainer = $BarContainer
@onready var background: ColorRect = $Background

var safe_top: float = 0.0

func _ready() -> void:
	background.resized.connect(_update_shader_rect_size.bind(background))
	_update_shader_rect_size(background)

	get_viewport().size_changed.connect(apply_safe_top)
	apply_safe_top()

func _update_shader_rect_size(rect: ColorRect) -> void:
	var mat := rect.material as ShaderMaterial
	if mat:
		mat.set_shader_parameter("rect_size", rect.size)

func apply_safe_top() -> void:
	var window_height := DisplayServer.window_get_size().y
	if window_height == 0:
		return
	safe_top = DisplayServer.get_display_safe_area().position.y
	safe_top *= get_viewport().get_visible_rect().size.y / float(window_height)
	custom_minimum_size.y = safe_top
