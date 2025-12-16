class_name AttkFireball extends State

@onready var attack_timer: Timer = $Timer

var npc: CharacterBody2D

func _ready() -> void:
	npc = get_parent().get_parent()


func enter() -> void:
	npc.velocity = Vector2.ZERO
	
	var player = get_tree().get_first_node_in_group("player")
	if is_instance_valid(player):
		if player.global_position.x > npc.global_position.x:
			npc.animated_sprite.flip_h = false
		else:
			npc.animated_sprite.flip_h = true

	npc.animated_sprite.play("attack")
	attack_timer.start()


func exit() -> void:
	attack_timer.stop()


func update(_delta: float) -> void:
	pass

func _on_timer_timeout() -> void:
	if npc.has_method("spawn_fireball"):
		npc.spawn_fireball()
	
	transitioned.emit(self, "chase")
