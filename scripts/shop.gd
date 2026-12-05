extends Area2D

@onready var panel: Panel = $Panel
@onready var level_label_speed: Label = $Panel/Speed/Label3
@onready var cost_label_speed: Label = $Panel/Speed/Label2
@onready var level_label_oxygen: Label = $Panel/Oxygen/Label5
@onready var cost_label_oxygen: Label = $Panel/Oxygen/Label6

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	panel.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	level_label_speed.set_text("Level " + str(Global.data.speed_level))
	cost_label_speed.set_text(str(Global.data.speed_cost))
	level_label_oxygen.set_text("Level " + str(Global.data.oxygen_level))
	cost_label_oxygen.set_text(str(Global.data.oxygen_cost))
	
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

func _on_speed_pressed() -> void:
	if Global.data.carrot >= Global.data.speed_cost:
		Global.data.carrot -= Global.data.speed_cost
		Global.data.speed *= 1.2
		Global.data.speed_level += 1
		Global.data.speed_cost = roundi(Global.data.speed_cost * 1.5)
