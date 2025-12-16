extends Node

signal Heal(current_health, max_health)
signal Harm(current_health, max_health)
signal Death

const MAX_HEALTH: int = 24

# The setter ensures the health value is clamped and emits the Harm/Heal signal
var health: int = MAX_HEALTH:
	set(value):
		health = clamp(value, 0, MAX_HEALTH)
		if health <= 0:
			Death.emit()
		elif value < health: # Only emit Harm if the new value is less than the current health
			Harm.emit(health, MAX_HEALTH)
		else:
			Heal.emit(health, MAX_HEALTH)

func _ready() -> void:
	reset()

func reset() -> void:
	health = MAX_HEALTH
	# Note: The health setter already emits Heal, but we can emit it again here 
	# just for a clean slate if needed by other systems.
	Heal.emit(health, MAX_HEALTH)

func heal_to_max() -> void:
	# This function is used by other scripts that specifically want to restore health
	health = MAX_HEALTH
	Heal.emit(health, MAX_HEALTH)
	
func heal(amount: int) -> void:
	health += amount
	Heal.emit(health, MAX_HEALTH)

func harm(amount: int) -> void:
	# --- CRITICAL FIX: INVULNERABILITY CHECK HERE ---
	if Cheats.is_invulnerable:
		print("Cheat active: Damage prevented at source!")
		# Stop execution before health is modified
		return
	# -----------------------------------------------
	
	# Only decrease health if not invulnerable
	health -= amount
	Harm.emit(health, MAX_HEALTH)
	
	if health <= 0:
		Death.emit()
