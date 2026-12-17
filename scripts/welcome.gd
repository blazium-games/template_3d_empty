extends CanvasLayer

# The welcome card on the empty opener. It only explains the next step;
# the rules live in scripts/rules.gd. Delete this node when you build.

const OK_TINT := Color("#d9a6f2")
const BAD_TINT := Color("#ff8a9a")

@onready var card: Control = $Card
@onready var next_line: Label = $Card/Body/NextLine
@onready var leap_line: Label = $Card/Body/LeapLine
@onready var stage_line: Label = $Card/Body/StageLine
@onready var notice: Label = $Card/Body/Notice
@onready var fade: ColorRect = $Fade

var card_x := 0.0

func _ready() -> void:
	card_x = card.position.x
	card.modulate.a = 0.0
	create_tween().tween_property(card, "modulate:a", 1.0, 0.6)

# Called by the presenter with the result of view_ready().
func show_camera(found: bool) -> void:
	if found:
		next_line.text = "Camera found. Delete this Welcome node and build."

func mark_ready() -> void:
	leap_line.text = "[x] Space   the root is ready"
	_flash(leap_line)
	_say("Root marked ready. F or click opens the stage.", true)
	$ReadySound.play()

func reject(text: String) -> void:
	_say(text, false)
	$RejectSound.play()
	var tween := create_tween()
	for step in [12.0, -10.0, 6.0, 0.0]:
		tween.tween_property(card, "position:x", card_x + step, 0.05)

# Plays the confirm sound and fades out; await it before changing scene.
func leave() -> void:
	stage_line.text = "[x] F / click   opening the stage"
	_flash(stage_line)
	_say("Gate open. Loading the example stage.", true)
	$OpenSound.play()
	var tween := create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.45)
	await tween.finished

func _say(text: String, ok: bool) -> void:
	notice.text = text
	notice.modulate = OK_TINT if ok else BAD_TINT

func _flash(line: Label) -> void:
	line.modulate = Color(2, 2, 2)
	create_tween().tween_property(line, "modulate", OK_TINT, 0.4)
