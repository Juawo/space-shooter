@tool
extends Control

@onready var header_title: Label = $TitlesContainer/VBoxContainer/HeaderTitle
@onready var header_subtitle: Label = $TitlesContainer/VBoxContainer/HeaderSubtitle
@onready var bar_container: MarginContainer = $BarContainer
@onready var background: ColorRect = $Background
@onready var detail: ColorRect = $Detail
@onready var titles_container: MarginContainer = $TitlesContainer

var safe_top: float = 0.0
const BASE_HEIGHT: float = 56.0
const BASE_TITLE_MARGIN_TOP: int = 4

func _ready() -> void:
	background.resized.connect(_update_shader_rect_size.bind(background))
	detail.resized.connect(_update_shader_rect_size.bind(detail))
	_update_shader_rect_size(background)
	_update_shader_rect_size(detail)

	if Engine.is_editor_hint():
		return
	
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
	custom_minimum_size.y = BASE_HEIGHT + safe_top
	bar_container.offset_top = safe_top
	titles_container.add_theme_constant_override("margin_top", BASE_TITLE_MARGIN_TOP + int(round(safe_top)))

func set_titles(title : String, subtitle : String = "") -> void:
	header_title.text = title
	if subtitle.is_empty():
		header_subtitle.visible = false
	else :
		header_subtitle.visible = true
		header_subtitle.text = subtitle
