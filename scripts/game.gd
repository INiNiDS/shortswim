extends Node2D

const START_CROP: Vector2i = Vector2i(2, 6)
const FIRST_CROP: Vector2i = Vector2i(3, 6)
const SECOND_CROP: Vector2i = Vector2i(4, 6)
const THIRD_CROP: Vector2i = Vector2i(5, 6)
const FOURTH_CROP: Vector2i = Vector2i(6, 6)
const LAST_CROP: Vector2i = Vector2i(7, 6)

const STAGES: Array = [
	START_CROP,
	FIRST_CROP,
	SECOND_CROP,
	THIRD_CROP,
	FOURTH_CROP,
	LAST_CROP
]

@onready var tilemap: TileMapLayer = $TileMap/Main
@onready var tilemap2: TileMapLayer = $TileMap/Crops
@onready var label: Label = $Label

var current_crop: Area2D = null
var in_goto: bool = false

func _ready() -> void:
	Global.crop_grew.connect(_on_crop_grew)
	if Global.data.plant_places.is_empty():
		for plant in $Crops.get_children():
			Global.data.plant_places[plant.name] = {}
	
			for crop in plant.get_children():
				if crop is Area2D and not Global.data.plant_places[plant.name].has(crop.name):
					var shape: CollisionShape2D = crop.get_node("CollisionShape2D")
					var local_pos: Vector2 = tilemap.to_local(shape.global_position)
					var tile_coords: Vector2i = tilemap.local_to_map(local_pos)
	
					Global.data.plant_places[plant.name][crop.name] = {
						"planted": false,
						"coords": tile_coords,
						"stage": 0,
						"timer": 0.0
					}
	
					
	for crops in Global.data.plant_places.values():
		for crop in crops.values():
			if crop["planted"]:
				tilemap2.set_cell(crop["coords"], 0, STAGES[crop["stage"]])
				
	for plant in $Crops.get_children():
		for crop in plant.get_children():
			if crop is Area2D:
				crop.body_entered.connect(_on_crop_body_entered.bind(crop))
				crop.body_exited.connect(_on_crop_body_exited.bind(crop))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if in_goto:
			Global.save_data()
			get_tree().change_scene_to_file("res://scenes/ocean.tscn")
		elif current_crop != null:
			var plant_id: StringName = current_crop.get_parent().name
			var crop_id: StringName = current_crop.name
			var crop_data = Global.data.plant_places[plant_id][crop_id]
			
			if not crop_data["planted"] and Global.data.crops > 0:
				tilemap2.set_cell(crop_data["coords"], 0, START_CROP)
				crop_data["planted"] = true
				Global.data.crops -= 1
				Global.save_data()
			elif crop_data["planted"] and crop_data["stage"] == 5:
				crop_data["planted"] = false
				tilemap2.erase_cell(crop_data["coords"])
				crop_data["stage"] = 0
				crop_data["timer"] = 0.0
				Global.data.carrot += 1
				Global.save_data()
				
			
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = true
		label.show()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = false
		label.hide()

func _on_crop_body_entered(body: Node2D, crop: Area2D) -> void:
	if body.name == "Player":
		current_crop = crop

func _on_crop_body_exited(body: Node2D, crop: Area2D) -> void:
	if body.name == "Player" and current_crop == crop:
		current_crop = null
		
func _on_crop_grew(coords: Vector2i, stage: int) -> void:
	tilemap2.set_cell(coords, 0, STAGES[stage])