extends CanvasLayer
## Small campaign text overlay.

@onready var label: Label = $Panel/Label
var timer := 0.0

func _ready() -> void:
    add_to_group("dialogue")
    $Panel.visible = false

func show_message(message: String, seconds := 3.0) -> void:
    label.text = message
    $Panel.visible = true
    timer = seconds

func _process(delta: float) -> void:
    if timer > 0.0:
        timer -= delta
        if timer <= 0.0:
            $Panel.visible = false
