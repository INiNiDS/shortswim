extends Node

var is_map_open: bool = false # Don't need to be saved in super_save.gd
const SAVE_PATH: String = "user://save_game.tres"
var data: SuperSaver # YA BOY

func _ready() -> void:
	
	load_data()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("save"):
		save_data()
	elif Input.is_action_just_pressed("reset"):
		reset()
	for crops in data.plant_places.values():
		for crop in crops.values():
			if crop["planted"]:
				if crop["stage"] != 5:
					crop["timer"] += delta
					if crop["timer"] >= data.seed_one_stage_time:
						crop["stage"] += 1
						crop_grew.emit(crop["coords"], crop["stage"])
						crop["timer"] = 0.0

func save_data() -> void:
	ResourceSaver.save(data, SAVE_PATH)

func load_data() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		data = ResourceLoader.load(SAVE_PATH)
	else:
		data = SuperSaver.new()

func reset() -> void:
	data = SuperSaver.new()
	save_data()

signal crop_grew(coords: Vector2i, stage: int)

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_data()