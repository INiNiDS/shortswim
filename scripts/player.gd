extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var swim_shape: CollisionShape2D = $SwimShape
@onready var run_shape: CollisionShape2D = $RunShape
@onready var idle_shape: CollisionShape2D = $IdleShape
const BASIC_SPEED: float = 120.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	set_idle()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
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
			if anim.animation != "swim":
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