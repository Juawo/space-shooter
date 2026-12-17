extends Control


# Main Componets
@onready var navigation_bar: HBoxContainer = $VBoxContainer/NavigationBar
@onready var header: Control = $VBoxContainer/Header

# Pages
@onready var main_menu: Control = $VBoxContainer/PageContainer/MainMenu
@onready var leaderboard: Control = $VBoxContainer/PageContainer/Leaderboard
@onready var settings: Control = $VBoxContainer/PageContainer/Settings

var current_page : Control = null
var is_showing : bool = false

# Tabs
@onready var pages : Dictionary = {
	NavigationBar.Tab.Leaderboard : leaderboard,
	NavigationBar.Tab.Home : main_menu,
	NavigationBar.Tab.Settings : settings
	}

func _ready() -> void:
	navigation_bar.tab_changed.connect(_on_tab_changed)
	_on_tab_changed(NavigationBar.Tab.Home)

func _on_tab_changed(tab : int) -> void :
	var next_page = pages[tab]
	if current_page == next_page : return
	
	if current_page != null :
		if current_page.has_method("on_tab_exit") :
			current_page.on_tab_extit()
		current_page.visible = false
	
	current_page = next_page
	current_page.visible = true
	
	if current_page.has_method("on_tab_enter") :
		current_page.on_tab_enter()
	
	match tab :
		NavigationBar.Tab.Leaderboard : 
			header.set_titles("Leaderboard")
		NavigationBar.Tab.Home :
			header.set_titles("HighScore", str(SaveManager.high_score))
		NavigationBar.Tab.Settings :
			header.set_titles("Settings")

func show_menu() -> void:
	visible = true
	is_showing = true

func hide_menu() -> void :
	visible = false
	is_showing = false
