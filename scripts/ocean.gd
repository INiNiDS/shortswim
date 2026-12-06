extends Node2D

@onready var tilemap: TileMapLayer = $TileMapLayer
@onready var label: Label = $Label
@onready var hud: CanvasLayer = $Player/Hud

const SEED_SCENE: PackedScene = preload("res://scenes/seed.tscn")
const INNER_LEFT_TOP: Vector2i = Vector2i(3, 3)
const INNER_LEFT_BOTTOM: Vector2i = Vector2i(3, 63)
const INNER_RIGHT_BOTTOM: Vector2i = Vector2i(460,  63)
const INNER_RIGHT_TOP: Vector2i = Vector2i(460, 3)
const MIN_W: int = 13
const MAX_W: int = 30
const MIN_H: int = 14
const MAX_H: int = 35

var oxygen: float = Global.data.max_oxygen
var in_goto: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ts: TileSet = tilemap.tile_set
	var x: int = INNER_LEFT_TOP.x
	var end_x: int = INNER_RIGHT_BOTTOM.x + 1 
	var end_y: int = INNER_RIGHT_BOTTOM.y + 1
	var count: int = ts.get_patterns_count()
	var spawn_cell: Vector2i = tilemap.local_to_map(tilemap.to_local($Player.global_position))
	while x < end_x:
		var w: int = randi_range(MIN_W, MAX_W)
		var y: int = INNER_LEFT_TOP.y
		
		if end_x - (x + w) < MIN_W:
			w = end_x - x
		
		while y < end_y:
			var h: int = randi_range(MIN_H, MAX_H)
			
			if end_y - (y + h) < MIN_H:
				h = end_y - y
				
			var placed: int = 0
			for attempt in range(20):	
				var index: int = randi_range(0, count - 1)
				var pattern: TileMapPattern = ts.get_pattern(index)
				var s: Vector2i = pattern.get_size()
				var rx: int = randi_range(x, x + w - s.x)
				var ry: int = randi_range(y, y + h - s.y)
				if can_place(Vector2i(rx, ry), pattern, spawn_cell):
					tilemap.set_pattern(Vector2i(rx, ry), pattern)
					placed += 1
					if placed == 2:
						break

			y += h
		x += w
	
	var used_cells: Array[Vector2i] = []
	
	for i in range(randi_range(40, 50)):
		for attempt in range(50):
			var sx: int = randi_range(INNER_LEFT_TOP.x + 15, INNER_RIGHT_BOTTOM.x - 2)
			var sy: int = randi_range(INNER_LEFT_TOP.y + 2, INNER_RIGHT_BOTTOM.y - 2)
			var cell: Vector2i = Vector2i(sx, sy)
			if is_seed_spot_free(cell, used_cells):
				var seed_node: Area2D = SEED_SCENE.instantiate()
				seed_node.global_position = tilemap.to_global(tilemap.map_to_local(cell))
				add_child(seed_node)
				used_cells.append(cell)
				break

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !Global.is_map_open:
		oxygen -= delta
		if in_goto and Input.is_action_just_pressed("interact"):
			Global.save_data()
			get_tree().change_scene_to_file("res://scenes/game.tscn")
			return 
		hud.show_oxygen()
		hud.set_vl(oxygen)
		if oxygen <= 0.0:
			Global.reset()
			get_tree().change_scene_to_file("res://scenes/death.tscn") # You think i want to spare??

func can_place(pos: Vector2i, pat: TileMapPattern, spawn_cell: Vector2i) -> bool:
	for cell in pat.get_used_cells():
		var target: Vector2i = pos + cell
		
		if Vector2(target).distance_to(Vector2(spawn_cell)) < 8.0:
			return false
		
		for dx in range(-2, 3):
			for dy in range(-2, 3):
				if tilemap.get_cell_source_id(target + Vector2i(dx, dy)) != -1:
					return false
				
	return true	
		
func is_seed_spot_free(cell: Vector2i, used_cell: Array[Vector2i]) -> bool:
	for other in used_cell:
		if Vector2(cell).distance_squared_to(Vector2(other)) <= 100.0:
			return false
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			if tilemap.get_cell_source_id(cell + Vector2i(dx, dy)) != -1:
				return false
	return true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = false
		label.hide()
		

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = true
		label.show()