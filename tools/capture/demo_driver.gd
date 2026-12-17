extends Node

# Plays the opener the way a person would and checks each rule on stdout.
# Run it from this folder:
#   blazium --path . res://tools/capture/capture.tscn
# It does nothing until the scene runs, so opening it in the editor is safe.
# Set DEMO_NO_CAPTIONS=1 to hide the captions (used for the header frame).

const OPENER := preload("res://scenes/opener.tscn")
const FONT := preload("res://assets/font_m5x7/m5x7.ttf")

# Each step fires once, at its time in seconds.
const STEPS := [
	[1.5, "press_early"],
	[3.5, "check_early"],
	[4.5, "press_leap"],
	[5.5, "dim_light"],
	[6.5, "press_dim"],
	[8.0, "check_dim"],
	[8.5, "fix_light"],
	[9.5, "press_click"],
	[10.5, "check_stage"],
	[11.5, "halt_on"],
	[12.5, "halt_off"],
	[14.5, "finish"],
]

var clock := 0.0
var next_step := 0
var opener: Node = null
var caption: Label = null
var checks := 0
var misses := 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_add_caption()
	opener = OPENER.instantiate()
	_mount.call_deferred()

# The opener becomes the current scene, so its own scene change frees it
# and not this driver.
func _mount() -> void:
	get_tree().root.add_child(opener)
	get_tree().current_scene = opener
	_say("A blank root. The card says what to add next.")

func _process(delta: float) -> void:
	clock += delta
	while next_step < STEPS.size() and clock >= STEPS[next_step][0]:
		call(STEPS[next_step][1])
		next_step += 1

func press_early() -> void:
	_say("F before Space: the stage stays locked.")
	_tap("primary")

func check_early() -> void:
	_check(_on_opener(), "primary before leap is rejected")

func press_leap() -> void:
	_say("Space marks the root ready.")
	_tap("leap")

func dim_light() -> void:
	_check(opener.rules.root_marked, "leap marks the root")
	opener.rules.lamp_energy = 5.0
	_say("Light energy set to 5.0, outside 0 to 4.")

func press_dim() -> void:
	_tap("primary")

func check_dim() -> void:
	_check(_on_opener(), "light outside 0 to 4 is rejected")
	_say("Rejected: light_ready(5.0) is false.")

func fix_light() -> void:
	opener.rules.lamp_energy = 1.5
	_say("Light back to 1.5. Left click opens the stage.")

func press_click() -> void:
	var down := InputEventMouseButton.new()
	down.button_index = MOUSE_BUTTON_LEFT
	down.position = Vector2(640, 360)
	down.pressed = true
	Input.parse_input_event(down)
	var up := down.duplicate()
	up.pressed = false
	Input.parse_input_event(up)

func check_stage() -> void:
	var scene := get_tree().current_scene
	_check(scene != null and scene.name == "Follow", "click opens scenes/stage.tscn")
	_check(get_viewport().get_camera_3d() != null, "stage has a current camera")
	_say("The example stage: camera, sun, sky, floor, props.")

func halt_on() -> void:
	_tap("halt")
	_say("Esc pauses. Esc again resumes.")

func halt_off() -> void:
	_check(get_tree().paused, "Esc pauses")
	_tap("halt")

func finish() -> void:
	_check(not get_tree().paused, "Esc resumes")
	print("DEMO done: checks=%d misses=%d" % [checks, misses])
	get_tree().quit(misses)

func _tap(action: String) -> void:
	var press := InputEventAction.new()
	press.action = action
	press.pressed = true
	Input.parse_input_event(press)
	var lift := InputEventAction.new()
	lift.action = action
	lift.pressed = false
	Input.parse_input_event(lift)

func _on_opener() -> bool:
	return is_instance_valid(opener) and get_tree().current_scene == opener

func _check(ok: bool, label: String) -> void:
	checks += 1
	if not ok:
		misses += 1
	print("%s %s" % ["PASS" if ok else "MISS", label])

func _add_caption() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	caption = Label.new()
	caption.visible = OS.get_environment("DEMO_NO_CAPTIONS") != "1"
	caption.position = Vector2(40, 600)
	caption.add_theme_font_override("font", FONT)
	caption.add_theme_font_size_override("font_size", 48)
	caption.add_theme_color_override("font_outline_color", Color.BLACK)
	caption.add_theme_constant_override("outline_size", 8)
	layer.add_child(caption)

func _say(text: String) -> void:
	caption.text = text
	print("demo: %s" % text)
