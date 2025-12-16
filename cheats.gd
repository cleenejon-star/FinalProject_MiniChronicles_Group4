extends Node

# Ensure both cheats start OFF (false)
var is_invulnerable: bool = false
var is_one_hit: bool = false

func _unhandled_input(event: InputEvent) -> void:
	# Check for Invulnerability (F9)
	# We use event.is_action_pressed() here for the standard input handling
	if event.is_action_pressed("cheat_invulnerable"): 
		toggle_invulnerability()
		get_viewport().set_input_as_handled()
	
	# Check for One-Hit Kill (F10)
	# We use is_action_just_pressed for robustness against startup glitches.
	# The event handling is moved to _process for this check.
	pass # Don't handle the F10 input here. We'll use _process.

func _process(_delta):
	# Using Input.is_action_just_pressed is more reliable for preventing startup activation
	if Input.is_action_just_pressed("cheat_one_hit"): # <-- ACTION NAME BACK TO 'cheat_one_hit'
		toggle_one_hit()
		
func toggle_invulnerability() -> void:
	is_invulnerable = not is_invulnerable
	if is_invulnerable:
		print("--- CHEAT ACTIVATED: Invulnerability ON (F9) ---")
	else:
		print("--- CHEAT DEACTIVATED: Invulnerability OFF (F9) ---")

func toggle_one_hit() -> void:
	is_one_hit = not is_one_hit
	if is_one_hit:
		print("--- CHEAT ACTIVATED: One-Hit Kill ON (F10) ---")
	else:
		print("--- CHEAT DEACTIVATED: One-Hit Kill OFF (F10) ---")
