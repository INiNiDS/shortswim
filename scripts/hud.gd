extends CanvasLayer

@onready var label: Label = $Panel/Label
@onready var label2: Label = $Panel/Label3
@onready var oxygen: TextureProgressBar = $Oxygen

func _ready() -> void:
	oxygen.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.set_text(str(Global.data.crops))
	label2.set_text(str(Global.data.carrot))
	oxygen.max_value = Global.data.max_oxygen

func show_oxygen() -> void:
	oxygen.show()

func hide_oxygen() -> void:
	oxygen.hide()

func set_vl(vl: float) -> void:
	oxygen.value = vl
