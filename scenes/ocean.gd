extends Node2D

@onready var tilemap: TileMapLayer = $TileMapLayer
const INNER_LEFT_TOP: Vector2i = Vector2i(3, 3)
const INNER_LEFT_BOTTOM: Vector2i = Vector2i(3, 63)
const INNER_RIGHT_BOTTOM: Vector2i = Vector2i(461,  63)
const INNER_RIGHT_TOP: Vector2i = Vector2i(461, 3)
const MIN_W: int = 15
const MAX_W: int = 30
const MIN_H: int = 16
const MAX_H: int = 35

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ts: TileSet = tilemap.tile_set
	var count: int = ts.get_patterns_count()
	var index: int = randi_range(0, count - 1)
	var pattern: TileMapPattern = ts.get_pattern(index)
	tilemap.set_pattern(INNER_LEFT_TOP, pattern)
	
	var x: int = INNER_LEFT_TOP.x
	var end_x: int = INNER_RIGHT_BOTTOM.x + 1 
	var end_y: int = INNER_RIGHT_BOTTOM.y + 1
	while x < end_x:
		var w: int = randi_range(MIN_W, MAX_W)
		var y: int = INNER_LEFT_TOP.y
		
		if end_x - (x + w) < MIN_W:
			w = end_x - x
		
		while y < end_y:
			var h: int = randi_range(MIN_H, MAX_H)
			
			if end_y - (y + h) < MIN_H:
				h = end_y - y
			
			y += h
	
		x += w
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
