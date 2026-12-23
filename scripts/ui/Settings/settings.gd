extends Control

enum Controls { TILT, TOUCH }
var music_volume : float = 100.0
var sfx_volume : float = 100.0
var sensibility : float = 100.0
var language : int
var controlMode : Controls = Controls.TILT

var update_nickname_scene : PackedScene = preload("res://scenes/ui/Settings/nickname_update_panel.tscn")

@onready var music_slider: HSlider = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sound/SoundContainer/MusicSlider
@onready var music_value: Label = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sound/SoundContainer/MusicValue

@onready var sfx_slider: HSlider = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sound/SFXContainer2/SFXSlider
@onready var sfx_value: Label = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sound/SFXContainer2/SFXValue

@onready var sensibilityt_slider: HSlider = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sensibility/SensibilityContainer/SensibilitytSlider
@onready var sensibility_value: Label = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Sensibility/SensibilityContainer/SensibilityValue

@onready var language_option: OptionButton = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Language/LanguageOption

@onready var tilt_button: Button = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Controls/ControlsOptions/TiltButton
@onready var touch_button: Button = $VBoxContainer/ContentSettings/VBoxContainer/Panel/MarginContainer/VBoxContainer/Controls/ControlsOptions/TouchButton

func on_tab_enter() -> void :
	music_volume = SaveManager.music_volume
	sfx_volume = SaveManager.sfx_volume
	
	music_slider.set_value_no_signal(music_volume)
	music_value.text = str(music_volume)  + "%"
	
	sfx_slider.set_value_no_signal(sfx_volume)
	sfx_value.text = str(sfx_volume)  + "%"
	
	sensibility = SaveManager.sensibility
	sensibilityt_slider.set_value_no_signal(sensibility)
	sensibility_value.text = str(sensibility)
	
	language = SaveManager.language
	language_option.select(language)

	controlMode = SaveManager.control_mode as Controls
	tilt_button.set_pressed_no_signal((controlMode == Controls.TILT))
	touch_button.set_pressed_no_signal((controlMode == Controls.TOUCH))
	
	old_music_value = music_volume
	old_sense_value = sensibility
	old_sfx_value = sfx_volume
	
	
func on_tab_exit() -> void:
	save_configuration()

func save_configuration() -> void:
	SaveManager.music_volume = music_volume
	SaveManager.sfx_volume = sfx_volume
	SaveManager.language = language
	SaveManager.control_mode = controlMode
	SaveManager.sensibility = sensibility
	SaveManager.save_data()

func _on_language_option_item_selected(index: int) -> void:
	SoundManager.play_click()
	language = index
	save_configuration()

func _on_tilt_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		controlMode = Controls.TILT
		SoundManager.play_click()
		save_configuration()

func _on_touch_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		controlMode = Controls.TOUCH
		SoundManager.play_click()
		save_configuration()

var old_sense_value := 0.0
func _on_sensibilityt_slider_value_changed(value: float) -> void:
	sensibility = value
	sensibility_value.text = str(int(value/2)) + "%"
	if value >= old_sense_value :
		SoundManager.play_scroll(true)
	else :
		SoundManager.play_scroll(false)
	old_sense_value = value

func _on_change_button_pressed() -> void:
	SoundManager.play_click()
	var scene = update_nickname_scene.instantiate()
	scene.position = Vector2(0,20)
	add_child(scene)
	scene.nickname_changed.connect(_on_nickname_changed)
	save_configuration()

# TODO : Update this for the new design
func _on_nickname_changed(new_nickname : String) -> void :
	SoundManager.play_impact()

var old_sfx_value := 0.0
func _on_sfx_slider_value_changed(value: float) -> void:
	sfx_value.text = str(int(value)) + "%"
	sfx_volume = value
	SoundManager.update_sfx_volume(sfx_volume)
	if value >= old_sfx_value :
		SoundManager.play_scroll(true)
	else :
		SoundManager.play_scroll(false)
	old_sfx_value = value

var old_music_value := 0.0
func _on_music_slider_value_changed(value: float) -> void:
	music_value.text = str(int(value)) + "%"
	music_volume = value
	SoundManager.update_music_volume(music_volume)
	if value >= old_music_value :
		SoundManager.play_scroll(true)
	else :
		SoundManager.play_scroll(false)
	old_music_value = value

func _on_music_slider_drag_ended(value_changed: bool) -> void:
	if value_changed :
		save_configuration()

func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	if value_changed :
		save_configuration()

func _on_sensibilityt_slider_drag_ended(value_changed: bool) -> void:
	if value_changed :
		save_configuration()
