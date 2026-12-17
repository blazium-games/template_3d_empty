extends Node3D

# Example stage. RigEye is the current camera; it sways a little around
# the props so the light reads. Replace the sway when you add a player.

const FOCUS := Vector3(0, 0.4, -1)
const SWAY := 0.3

var clock := 0.0
var eye_start := Vector3.ZERO

@onready var eye: Camera3D = $RigEye
@onready var fade: ColorRect = $Note/Fade

func _ready() -> void:
	eye_start = eye.position
	create_tween().tween_property(fade, "color:a", 0.0, 0.6)

func _process(delta: float) -> void:
	clock += delta
	eye.position = eye_start.rotated(Vector3.UP, sin(clock * 0.3) * SWAY)
	eye.look_at(FOCUS)
