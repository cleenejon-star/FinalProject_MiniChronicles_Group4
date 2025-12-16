extends Area2D

@export var knockback: int = 200
@export_enum("High:8", "Medium:6", "Low:3") var damage: int = 5

const SPEED = 100
var direction: Vector2 = Vector2.RIGHT


func _ready() -> void:
	area_entered.connect(_on_collision)
	$VisibleOnScreenNotifier2D.screen_exited.connect(queue_free)


func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta

func _on_collision(area: Node) -> void:
	if area is Hurtbox and area.owner.is_in_group("player"):
		PlayerData.harm(damage)
		queue_free()
		
func _on_timer_timeout() -> void:
		queue_free()
