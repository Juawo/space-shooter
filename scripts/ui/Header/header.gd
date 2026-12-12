extends Control

@export var title: String 
@export var subTitle: String
@onready var header_title: Label = $Detail/TitlesContainer/VBoxContainer/HeaderTitle
@onready var header_subtitle: Label = $Detail/TitlesContainer/VBoxContainer/HeaderSubtitle

func _ready() -> void:
	header_title.text = title
	if !subTitle.is_empty():
		set_subtitle()

func set_subtitle() -> void :
	header_subtitle.visible = true
	header_subtitle.text = subTitle
