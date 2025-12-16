extends CanvasLayer


@onready var settings: Panel = $Settings

var mute_master = AudioServer.get_bus_index("Master")

func _ready():
	settings.visible = true



func _on_mute_toggled(toggled_on: bool) -> void:
	AudioServer.set_bus_mute(mute_master, toggled_on)
	print("Master Volume Mute set to: " + str(toggled_on))

func _on_fullscreen_check_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _input(event):
	if event.is_action_pressed("toggle_settings"):
		if visible:
			hide()
			get_tree().paused = false
			
		else:
			show()
			get_tree().paused = true

	elif event.is_action_pressed("ui_cancel") and visible:
		hide()
		get_tree().paused = false
