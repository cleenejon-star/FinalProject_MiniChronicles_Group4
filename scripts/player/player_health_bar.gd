extends ProgressBar # Assuming the script is attached to a ProgressBar node

# A simple function to update the bar's value
func _update_bar(p_current_health: int, p_max_health: int) -> void:
	# Use new, safer parameter names (p_current_health, p_max_health)
	
	# Set the maximum value of the bar (CRITICAL FOR STARTUP)
	max_value = float(p_max_health)
	
	# Set the current value of the bar
	value = float(p_current_health)

func _ready() -> void:
	# CRITICAL FIX 1: Connect the signals to the new update function '_update_bar'.
	# We connect both Heal (full reset) and Harm (damage) to the same function.
	PlayerData.Heal.connect(_update_bar)
	PlayerData.Harm.connect(_update_bar)
	
	# CRITICAL FIX 2: Manually trigger the first update in _ready()
	# This ensures the bar starts full by calling the update function 
	# with the current data right away. This should fix the "stuck at half" issue.
	# We use the correct properties from the PlayerData Autoload.
	_update_bar(PlayerData.health, PlayerData.MAX_HEALTH)
