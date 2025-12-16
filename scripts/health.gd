class_name Health extends Node

signal Heal
signal Harm
signal Death

@export var health_bar: ProgressBar
# Change the value for "Boss" here to increase the difficulty!
@export_enum("Boss:150", "High:12", "Medium:8", "Low:6") var MAX_HEALTH: int = 6

var health: int = MAX_HEALTH:
	set(value):
		health = clamp(value, 0, MAX_HEALTH)
		if health_bar:
			health_bar.value = health

func _ready() -> void:
	reset()
	if health_bar:
		health_bar.max_value = MAX_HEALTH

func reset() -> void:
	health = MAX_HEALTH

func heal(amount: int) -> void:
	health += amount
	Heal.emit()

func harm(amount: int) -> void:
	# This line reduces health, which triggers the setter (which clamps the value)
	health -= amount
	Harm.emit()
	
	# CRITICAL FIX: The death check must be run here after harm and clamp.
	if health <= 0:
		Death.emit()

func show_health_bar(value: bool) -> void:
	if health_bar:
		health_bar.visible = value
