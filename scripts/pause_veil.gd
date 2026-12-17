extends Control

# Shows "Paused / Esc to resume" while BootGuard has the tree paused.

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

func _process(_delta: float) -> void:
	visible = get_tree().paused
