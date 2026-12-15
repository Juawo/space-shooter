extends HBoxContainer

@export var normal_height := 100.0
@export var active_height := 120.0

@export var transition_duration := 0.35

@onready var navigation_bar: HBoxContainer = $"."
var active_tweens : Dictionary[BaseButton,Tween]

func _ready() -> void:
	custom_minimum_size.y = active_height
	var buttons = navigation_bar.get_children()
	for btn in buttons :
		if btn is BaseButton:
			if btn.button_pressed :
				btn.custom_minimum_size.y = active_height
			else :
				btn.custom_minimum_size.y = normal_height
			btn.toggled.connect(toggle_handler.bind(btn))

func toggle_handler(toggled_on : bool, button : BaseButton) -> void :
	if active_tweens.has(button):
		if active_tweens[button].is_valid():
			active_tweens[button].kill()
	
	var tween = create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_IN_OUT)
	if toggled_on :
		tween.tween_property(button, "custom_minimum_size:y", active_height, transition_duration)
	else :
		tween.tween_property(button, "custom_minimum_size:y", normal_height, transition_duration)
	active_tweens[button] = tween
	
	
