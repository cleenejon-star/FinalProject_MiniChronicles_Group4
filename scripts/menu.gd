extends CanvasLayer

@onready var menu_buttons: VBoxContainer = $Control/PanelContainer/Title_container/Menu_buttons
@onready var title_text: Label = $Control/PanelContainer/Title_container/Title
@onready var settings: Panel = $Settings

var mute_master = AudioServer.get_bus_index("Master")

func _ready():
	menu_buttons.visible = true
	title_text.visible = true
	settings.visible = false

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/scenes/open_cutscene.tscn")
	
func _on_settings_pressed() -> void:
	print ("settings pressed")
	menu_buttons.visible = false
	title_text.visible = false
	settings.visible = true

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_back_button_pressed() -> void:
	_ready()

func _on_mute_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(mute_master, toggled_on)
	print("Master Volume Mute set to: " + str(toggled_on))

func _on_fullscreen_check_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_resolution_option_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1920,1080))
		1:
			DisplayServer.window_set_size(Vector2i(1600,900))
		2:
			DisplayServer.window_set_size(Vector2i(1280,720))
		3:
			DisplayServer.window_set_size(Vector2i(852,480))


func _input(event):
		if visible and get_tree().is_paused():
			if event.is_action_pressed("ui_cancel"):
				get_tree().get_root().set_input_as_handled()
			if settings.visible:
				_on_back_button_pressed()
			else:
					hide()
					get_tree().paused = false
