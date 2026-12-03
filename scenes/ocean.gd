extends Node2D

@onready var tilemap: TileMapLayer = $TileMapLayer
@onready var label: Label = $Label

const INNER_LEFT_TOP: Vector2i = Vector2i(3, 3)
const INNER_LEFT_BOTTOM: Vector2i = Vector2i(3, 63)
const INNER_RIGHT_BOTTOM: Vector2i = Vector2i(460,  63)
const INNER_RIGHT_TOP: Vector2i = Vector2i(460, 3)
const MIN_W: int = 13
const MAX_W: int = 30
const MIN_H: int = 14
const MAX_H: int = 35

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


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if in_goto and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")
		Global.save_data()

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
		


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = false
		label.hide()
		

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		in_goto = true
		label.show()