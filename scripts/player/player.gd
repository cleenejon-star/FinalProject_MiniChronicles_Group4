class_name Player extends CharacterBody2D

@onready var player_animated_sprite: AnimatedSprite2D = $PlayerAnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var roll_timer: Timer = $RollTimer
@onready var roll_cooldown_timer: Timer = $RollCooldownTimer
@onready var hit_flash_animation_player: AnimationPlayer = $HitFlashAnimationPlayer
@onready var cheat_button = $CanvasLayer/CheatsBtn
@onready var cheat_button2 = $CanvasLayer/CheatsBtn2

var is_invincible = false      # Controlled by Button 1
var is_one_hit_kill = false    # Controlled by Button 2

@export var MOVE_SPEED: int = 110
@export var ACCELERATION: int = 12
@export var ROLL_SPEED: int = 220
@export var ROLL_DURATION: float = 0.2
@export var ROLL_COOLDOWN: float = 0.8

var input_dir: Vector2 = Vector2.ZERO
var is_rolling: bool = false
var can_roll: bool = true


func _ready() -> void:
	add_to_group("player") 
	PlayerData.Harm.connect(_on_player_harm)
	PlayerData.Death.connect(_on_player_death)
	animation_tree.active = true
	roll_timer.wait_time = ROLL_DURATION
	roll_cooldown_timer.wait_time = ROLL_COOLDOWN
	
# CHECK: Is this a PC?
	if OS.has_feature("pc"):
		# Hide the Joystick (Need quotes because of the space in the name)
		$"CanvasLayer/Virtual Joystick".visible = false
		
		# Hide the other buttons
		$CanvasLayer/RollBtn.visible = false
		$CanvasLayer/InteractBtn.visible = false
		$CanvasLayer/JournalBtn.visible = false
		$CanvasLayer/CheatsBtn.visible = false
		$CanvasLayer/CheatsBtn2.visible = false

	# CHECK: Is this a Mobile phone?
	elif OS.has_feature("mobile"):
		# Show them all
		$"CanvasLayer/Virtual Joystick".visible = true
		$CanvasLayer/RollBtn.visible = true
		$CanvasLayer/InteractBtn.visible = true
		$CanvasLayer/JournalBtn.visible = true
		$CanvasLayer/CheatsBtn.visible = true
		$CanvasLayer/CheatsBtn2.visible = true



func _process(_delta: float) -> void:
	animate()

func _physics_process(delta: float) -> void:
	var speed: float = ROLL_SPEED if is_rolling else MOVE_SPEED
	input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if GameManager.process_input:
		# Use smooth movement with lerp (linear interpolation)
		velocity = lerp(velocity, input_dir * speed, delta * ACCELERATION)
		
		# Check for roll input (only if moving and not already on cooldown)
		if can_roll and input_dir != Vector2.ZERO and Input.is_action_just_pressed("roll"):
			roll()
			
		move_and_slide()

func animate() -> void:
	if GameManager.process_input:
		if input_dir.x < 0:
			player_animated_sprite.flip_h = true
		# If moving RIGHT, unflip sprite
		elif input_dir.x > 0:
			player_animated_sprite.flip_h = false

	var is_moving = input_dir != Vector2.ZERO and GameManager.process_input
	animation_tree["parameters/conditions/is_idling"] = not is_moving
	animation_tree["parameters/conditions/is_running"] = is_moving

	# Update AnimationTree roll condition
	animation_tree["parameters/conditions/is_rolling"] = is_rolling

func roll() -> void:
	is_rolling = true
	can_roll = false
	roll_timer.start()
	roll_cooldown_timer.start()

func _on_roll_timer_timeout() -> void:
	is_rolling = false

func _on_roll_cooldown_timer_timeout() -> void:
	can_roll = true

func _on_player_harm(_current_health: int, _max_health: int) -> void:
	if is_invincible or Cheats.is_invulnerable:
		print("Cheat active: Damage ignored!")
		return
	
	hit_flash_animation_player.play("hit_flash")
	
func _on_player_death() -> void:
	GameManager.process_input = false
	animation_tree.active = false
	animation_player.play("death")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "death":
		GameManager.reload_game()


func _on_cheats_btn_pressed():
	is_invincible = not is_invincible
	
	if is_invincible:
		cheat_button.modulate = Color(0, 1, 0) # Green
		print("GOD MODE: ON")
		
	else:
		cheat_button.modulate = Color(1, 1, 1) # Normal
		print("GOD MODE: OFF")


func _on_cheats_btn_2_pressed() -> void:
	is_one_hit_kill = not is_one_hit_kill
	
	if is_one_hit_kill:
		cheat_button2.modulate = Color(1, 0, 0) # Red
		print("ONE HIT KILL: ON")
	else:
		cheat_button2.modulate = Color(1, 1, 1) # Normal
		print("ONE HIT KILL: OFF")
