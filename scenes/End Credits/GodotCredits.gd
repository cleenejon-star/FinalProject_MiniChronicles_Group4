extends Control

@export var bg_color : Color = Color.BLACK
@export var to_scene : PackedScene = null
@export var title_color := Color.BLUE_VIOLET
@export var text_color := Color.WHITE
@export var title_font : FontFile = null
@export var text_font : FontFile = null
@export var Music : AudioStream = null
@export var Use_Video_Audio : bool = false
@export var Video : VideoStream = null

# --- NEW FONT SIZE EXPORTS ---
@export var title_font_size : int = 40 # Default size for titles
@export var text_font_size : int = 30  # Default size for crew names
# -----------------------------

const section_time := 2.0
const line_time := 2.0
const base_speed := 30
const speed_up_multiplier := 50.0

var scroll_speed : float = base_speed
var speed_up := false

@onready var colorrect := $ColorRect
@onready var videoplayer := $VideoPlayer
@onready var soundplayer := $AudioStreamPlayer
@onready var line := $CreditsContainer/Line

var started := false
var finished := false

var section
var section_next := true
var section_timer := 0.0
var line_timer := 0.0
var curr_line := 0
var lines := []

var credits = [
	[
		"🎬 [CREDITS] 🎬",
		"🎮 Game Title: Mini Chronicles : The Adventure of the Lost Kingdom 🎮"
	],[
		"💻 Developed by: 💻",
		"SYDNEY NINEZA",
		"CLINT JOHN CANDOL",
		"IVAN JONES FERNANDEZ",
		"BIEN JUNO SASING",
		"JAMES JAY ALEONAR",
	],[
		"💡 Instructor: 💡",
		"MR. KENT IVAN UNABIA"
	],[
		"🎶 Music & Sound Effects: 🎶",
		"FOREST BIRDS | SOUND EFFECTS | HIGH QUALITY | NO COPYRIGHT",
		"The Enchanted Cave 2 ",
		"Insect Factory",
		"Apple Cider",
		"Squashin Bugs",
		"Mega Man (NES) Music",
		"Katana Swing Cut/Knife slash sound/Knife Stab sound",
		"Phao - 2 Phut Hon | NO COPYRIGHT"
	],[
		"🖌️ Graphics and Assets: 🖼️",
		"Fantasy",
		"Player Sprites",
		"Cave Sprites",
		"Taiga Sprites"
	],[
		"🔧 Tools used ⚙️",
		"Developed with Godot Engine",
		"https://godotengine.org",
		"Art created with My Favourite Art Program",
		"https://myfavouriteartprogram.com"
	],[
		"❤️ Special thanks ❤️",
		"University of the Visayas BSIT - A1",
		"Family and Friends for their support",
		"My Pet",
		"My Girlfriends",
		"My Instructor"
	],[
		"⭐ Presented by: ⭐",
		"👑 GROUP 4 👑",
		"✨ THANK YOU FOR PLAYING! ✨"
	]
]

func _ready():
	colorrect.color = bg_color
	videoplayer.set_stream(Video)
	if !Use_Video_Audio:
		var stream = AudioStreamPlayer.new()
		stream.set_stream(Music)
		add_child(stream)
		videoplayer.set_volume_db(-80)
		stream.play()
	else:
		videoplayer.set_volume_db(0)
	videoplayer.play()
	

func _process(delta):
	scroll_speed = base_speed * delta
	
	if section_next:
		section_timer += delta * speed_up_multiplier if speed_up else delta
		if section_timer >= section_time:
			section_timer -= section_time
			
			if credits.size() > 0:
				started = true
				section = credits.pop_front()
				curr_line = 0
				add_line()
	
	else:
		line_timer += delta * speed_up_multiplier if speed_up else delta
		if line_timer >= line_time:
			line_timer -= line_time
			add_line()
	
	if speed_up:
		scroll_speed *= speed_up_multiplier
	
	if lines.size() > 0:
		for l in lines:
			l.set_global_position(l.get_global_position() - Vector2(0, scroll_speed))
			# NOTE: This line is still missing the size adjustment logic needed for Godot 4
			# to properly check if the line is off-screen, but will not crash the script.
			if l.get_global_position().y < l.get_line_height():
				lines.erase(l)
				l.queue_free()
	elif started:
		finish()


func finish():
	if not finished:
		finished = true
		if to_scene != null:
			var path = to_scene.get_path()
			get_tree().change_scene_to_file(path)
		else:
			get_tree().quit()


func add_line():
	var new_line = line.duplicate()
	new_line.text = section.pop_front()
	lines.append(new_line)
	
	if curr_line == 0:
		# Title Styling
		if title_font != null:
			new_line.set("theme_override_fonts/font", title_font)
		
		# CRITICAL: Set Title Font Size
		new_line.set("theme_override_font_sizes/font_size", title_font_size)
		
		new_line.set("theme_override_colors/font_color", title_color)
	
	else:
		# Text Styling
		if text_font != null:
			new_line.set("theme_override_fonts/font", text_font)
			
		# CRITICAL: Set Text Font Size
		new_line.set("theme_override_font_sizes/font_size", text_font_size)
		
		new_line.set("theme_override_colors/font_color", text_color)
	
	$CreditsContainer.add_child(new_line)
	
	if section.size() > 0:
		curr_line += 1
		section_next = false
	else:
		section_next = true


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		finish()
	if event.is_action_pressed("ui_down") and !event.is_echo():
		speed_up = true
	if event.is_action_released("ui_down") and !event.is_echo():
		speed_up = false
