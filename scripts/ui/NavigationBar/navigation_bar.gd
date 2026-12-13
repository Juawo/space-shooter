extends HBoxContainer

@export var normal_height := 100.0
@export var active_height := 120.0

@export var transition_duration := 0.5

const NAVIGATION_BAR_BUTTON_GROUP = preload("uid://bpgeqiqv50qgw")

var active_tweens : Dictionary[BaseButton,Tween]

func _ready() -> void:
	var buttons = NAVIGATION_BAR_BUTTON_GROUP.get_buttons()
	for btn in buttons :
			if btn.button_pressed :
				btn.custom_minimum_size.y = active_height
			else :
				btn.custom_minimum_size.y = normal_height
			btn.toggled.connect(toggle_handler.bind(btn))

func toggle_handler(toggled_on : bool, button : BaseButton) -> void :
	if active_tweens.has(button):
		if active_tweens[button].is_valid():
			active_tweens[button].kill()
	
	if toggled_on :
		var tween = create_tween()
		active_tweens[button] = tween
		tween.tween_property(button, "custom_minimum_size:y", active_height, transition_duration)
		tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	else :
		var tween = create_tween()
		active_tweens[button] = tween
		tween.tween_property(button, "custom_minimum_size:y", normal_height, transition_duration)
		tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	
	
	
