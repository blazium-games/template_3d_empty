extends Node3D

const Rules = preload("res://scripts/rules.gd")
var rules = Rules.new()
var leaving := false

# The welcome card is optional: delete the Welcome node and this still runs.
@onready var welcome: Node = get_node_or_null("Welcome")

func _ready() -> void:
	rules.lamp_energy = 1.5
	if not rules.light_ready(rules.lamp_energy):
		push_error("Empty 3D light is outside 0 to 4.")
	var has_view: bool = rules.view_ready(get_viewport().get_camera_3d() != null)
	if not has_view:
		push_error("Empty 3D has no current camera.")
	if welcome:
		welcome.show_camera(has_view)

func _unhandled_input(event: InputEvent) -> void:
	if leaving:
		return
	if event.is_action_pressed("leap"):
		rules.mark_root_ready()
		if welcome:
			welcome.mark_ready()
	if event.is_action_pressed("primary"):
		if rules.may_stage():
			_go("res://scenes/stage.tscn")
		elif welcome:
			welcome.reject(_why_locked())

# Names the first rule that keeps the stage closed.
func _why_locked() -> String:
	if not rules.root_marked:
		return "Locked: press Space to mark the root ready first."
	return "Locked: light energy %.1f is outside 0 to 4." % rules.lamp_energy

func _go(next_path: String) -> void:
	leaving = true
	if welcome:
		await welcome.leave()
	get_tree().change_scene_to_file(next_path)
