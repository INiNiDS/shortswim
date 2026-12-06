extends CharacterBody2D

@onready var standard_camera: Camera2D = $Camera2D
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var swim_shape: CollisionShape2D = $SwimShape
@onready var run_shape: CollisionShape2D = $RunShape
@onready var idle_shape: CollisionShape2D = $IdleShape

const BASIC_SPEED: float = 120.0

var map_open: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	set_idle()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	Global.is_map_open = map_open
	if map_open:
		velocity = Vector2.ZERO
		set_idle()
		return
	
	
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if Input.is_key_pressed(KEY_SHIFT):
		velocity = direction * Global.data.speed
	else:
		velocity = direction * BASIC_SPEED
	if direction.x != 0.0:
		anim.flip_h = direction.x < 0.0
	if direction == Vector2.ZERO:
		set_idle()
	else: 
		if get_tree().current_scene.name == "Ocean":
			if anim.animation != "swimming":
				set_swim()
		else:
			if anim.animation != "run":
				set_run()
	
	move_and_slide()

func set_idle() -> void:
	anim.play("idle")
	run_shape.disabled = true
	swim_shape.disabled = true
	idle_shape.disabled = false

func set_run() -> void:
	anim.play("run")
	swim_shape.disabled = true
	idle_shape.disabled = true
	run_shape.disabled = false
	
func set_swim() -> void:
	anim.play("swimming")
	idle_shape.disabled = true
	run_shape.disabled = true
	swim_shape.disabled = false

func toggle_map() -> void:
	var map_camera: Camera2D = get_tree().get_first_node_in_group("map_camera")
	if map_camera == null:
		return
	
	if map_open:
		map_open = false
		map_camera.enabled = false
		standard_camera.make_current()
	else: 
		map_open = true
		if map_camera.get("can_pan") == true:
			map_camera.global_position.x = clamp(global_position.x, map_camera.min_x, map_camera.max_x)
		map_camera.enabled = true
		map_camera.make_current()
		
func _input(input: InputEvent) -> void:
	if input.is_action_pressed("toogle_map"):
		toggle_map()