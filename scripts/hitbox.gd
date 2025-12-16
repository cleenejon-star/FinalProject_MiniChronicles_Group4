class_name Hitbox extends Area2D

@export_enum("High:8", "Medium:6", "Low:3", "Player Swing:1", "Player Pierce:2") var damage: int = 3
@export var knockback: int = 500

func _ready() -> void:
	# Ensure the signal connection happens if it hasn't already.
	if not area_entered.is_connected(_on_area_entered):
		area_entered.connect(_on_area_entered)

# This function runs when the Hitbox touches another Area2D (like an Enemy's Hurtbox)
func _on_area_entered(area: Area2D) -> void:
	# Get the parent of the area, which should be the Enemy (CharacterBody2D)
	var enemy = area.get_parent()
	
	# We check if the parent (Enemy) has the function we added (apply_damage)
	if enemy and enemy.has_method("apply_damage"):
		
		# --- CRITICAL: CALL THE CHEAT-AWARE FUNCTION ---
		# The enemy's apply_damage function handles the cheat logic internally.
		enemy.apply_damage(damage)
		
		# Handle knockback
		if enemy.has_method("apply_knockback"):
			# Calculate direction of knockback (away from player's Hitbox)
			var knockback_direction = (enemy.global_position - global_position).normalized()
			enemy.apply_knockback(knockback_direction * knockback)
			
		# Note: You may want to add a debounce or hit array here to prevent repeated hits per swing.
