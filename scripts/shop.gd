extends Area2D

@onready var panel: Panel = $Panel
@onready var level_label_speed: Label = $Panel/Speed/Label3
@onready var cost_label_speed: Label = $Panel/Speed/Label2
@onready var level_label_oxygen: Label = $Panel/Oxygen/Label5
@onready var cost_label_oxygen: Label = $Panel/Oxygen/Label6
@onready var max_label_speed: Label = $Panel/Speed/Label4
@onready var max_label_oxygen: Label = $Panel/Oxygen/Label7
@onready var speed_button: Button = $Panel/Speed
@onready var oxygen_button: Button = $Panel/Oxygen
@onready var seed_button: Button = $Panel/Seed
@onready var level_label_seed: Label = $Panel/Seed/Label5
@onready var cost_label_seed: Label = $Panel/Seed/Label6
@onready var max_label_seed: Label = $Panel/Seed/Label7

var is_speed_max: bool = false
var is_oxygen_max: bool = false
var is_seed_max: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	panel.hide()
	max_label_speed.hide()
	max_label_oxygen.hide()
	max_label_seed.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	level_label_speed.set_text("Level " + str(Global.data.speed_level))
	cost_label_speed.set_text(str(Global.data.speed_cost))
	level_label_oxygen.set_text("Level " + str(Global.data.oxygen_level))
	cost_label_oxygen.set_text(str(Global.data.oxygen_cost))
	level_label_seed.set_text("Level " + str(Global.data.seed_level))
	cost_label_seed.set_text(str(Global.data.seed_cost))
	if is_speed_max:
		speed_button.disabled = true
		level_label_speed.hide()
		cost_label_speed.hide()
		max_label_speed.show()
		is_speed_max = true
	if is_oxygen_max:
		oxygen_button.disabled = true
		level_label_oxygen.hide()
		cost_label_oxygen.hide()
		max_label_oxygen.show()
		is_oxygen_max = true
	if is_seed_max:
		seed_button.disabled = true
		level_label_seed.hide()
		cost_label_seed.hide()
		max_label_seed.show()
		is_seed_max = true
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		panel.show()


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		panel.hide()



func _on_oxygen_pressed() -> void:
	if Global.data.carrot >= Global.data.oxygen_cost:
		Global.data.carrot -= Global.data.oxygen_cost
		Global.data.max_oxygen *= 1.2
		Global.data.oxygen_level += 1
		Global.data.oxygen_cost = roundi(Global.data.oxygen_cost * 1.5)
		if Global.data.oxygen_level >= 10:
			oxygen_button.disabled = true
			level_label_oxygen.hide()
			cost_label_oxygen.hide()
			max_label_oxygen.show()
			is_oxygen_max = true

func _on_speed_pressed() -> void:
	if Global.data.carrot >= Global.data.speed_cost:
		Global.data.carrot -= Global.data.speed_cost
		Global.data.speed *= 1.2
		Global.data.speed_level += 1
		Global.data.speed_cost = roundi(Global.data.speed_cost * 1.5)
		if Global.data.speed_level >= 10:
			speed_button.disabled = true
			level_label_speed.hide()
			cost_label_speed.hide()
			max_label_speed.show()
			is_speed_max = true


func _on_seed_pressed() -> void:
	if Global.data.carrot >= Global.data.seed_cost:
		Global.data.carrot -= Global.data.seed_cost
		Global.data.seed_one_stage_time -= 1.5
		Global.data.seed_level += 1
		Global.data.seed_cost = roundi(Global.data.seed_cost * 1.5)
		if Global.data.seed_level >= 10:
			seed_button.disabled = true
			level_label_seed.hide()
			cost_label_seed.hide()
			max_label_seed.show()
			is_seed_max = true