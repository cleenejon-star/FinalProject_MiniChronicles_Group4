extends Node2D


@onready var dance_sound = $"Dancing Girl/AudioStreamPlayer"
@onready var master_sound = $AudioStreamPlayer


func _on_area_2d_body_entered(_body: Node2D) -> void:
	dance_sound.play()
	master_sound.stream_paused = true
	
