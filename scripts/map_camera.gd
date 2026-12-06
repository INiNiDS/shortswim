extends Camera2D

@export var can_pan: bool = true
@export var min_x: float = 960.0
@export var max_x: float = 6470.0
@export var pan_speed: float = 1000.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not enabled and can_pan:
		return

	var dir := Input.get_axis("move_left", "move_right")
	global_position.x = clamp(global_position.x + dir * pan_speed * delta, min_x, max_x)