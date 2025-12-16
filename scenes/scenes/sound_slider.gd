extends HSlider # Assuming HSlider, based on context of sound bus control

@export var sound_bus_name: String
var sound_bus_id: int

func _ready() -> void:
	# Note: HSlider/VSlider have a built-in property called 'value'
	sound_bus_id = AudioServer.get_bus_index(sound_bus_name)
	# Initialize slider value based on current volume
	value = linear_to_db(AudioServer.get_bus_volume_db(sound_bus_id))

# Rename parameter from 'value' to 'new_value' to avoid shadowing error
func _on_value_changed(new_value: float) -> void:
	var db = linear_to_db(new_value)
	AudioServer.set_bus_volume_db(sound_bus_id, db)
