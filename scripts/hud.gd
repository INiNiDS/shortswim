extends CanvasLayer

@onready var label: Label = $Label
@onready var label2: Label = $Label3

func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.set_text(str(Global.data.crops))
	label2.set_text(str(Global.data.carrot))
