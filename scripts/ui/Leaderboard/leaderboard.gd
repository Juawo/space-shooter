extends Control

@onready var v_box_container: VBoxContainer = $VBoxContainer/Panel/MarginContainer/ScrollContainer/VBoxContainer
@onready var erro_return: RichTextLabel = $VBoxContainer/Panel/MarginContainer/erro_return
var row_scene := load("res://scenes/ui/Leaderboard/leaderboard_row.tscn")

func _ready() -> void:
	ApiManager.got_leaderboard.connect(populate_leaderboard)

func on_tab_enter() -> void:
	clean_leaderboard()
	erro_return.visible = true
	ApiManager.get_leaderboard()

func on_tab_exit() -> void:
	clean_leaderboard()

func populate_leaderboard(status_code, data):
	clean_leaderboard()
	if not is_visible_in_tree() :
		return
	
	if status_code != 200:
		if status_code == null or status_code == 0:
			erro_return.visible = true
			erro_return.text = "[center][wave amp=40.0 freq=6.0 color=#FFFFFF][pulse color=#FFFFFF angle=0.0 height=1.05 freq=3.0]You are offline, the game can't fetch the data.[/pulse][/wave][/center]"
			return
		else:
			erro_return.visible = true
			erro_return.text = "[center][wave amp=40.0 freq=6.0 color=#FFFFFF][pulse color=#FFFFFF angle=0.0 height=1.05 freq=3.0]Error when trying to fetch the leaderboard - Status Code : %d[/pulse][/wave][/center]" % status_code
			return
	
	if data == null or typeof(data) != TYPE_ARRAY:
		erro_return.visible = true
		erro_return.text = "[center][wave amp=40.0 freq=6.0 color=#FFFFFF][pulse color=#FFFFFF angle=0.0 height=1.05 freq=3.0]Error in data coming from the server.[/pulse][/wave][/center]"
		return
	erro_return.visible = false
	SoundManager.play_scroll(true)
	for i in range(len(data)):
		var new_scene = row_scene.instantiate()
		v_box_container.add_child(new_scene)
		new_scene.populate(data[i])
		if i % 2 == 0:
			new_scene.get_node("Panel").self_modulate = Color(1, 1, 1, 0.05)

func clean_leaderboard() -> void:
	var rows = v_box_container.get_children()
	if rows.size() <= 0 :
		return
	for row in rows :
		row.queue_free()
