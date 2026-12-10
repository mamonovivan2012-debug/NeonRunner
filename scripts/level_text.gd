extends Label
## Intro text for campaign levels.

@export_multiline var message := ""
@export var duration := 4.0

func _ready() -> void:
    text = message
    if message.is_empty():
        visible = false
        return
    await get_tree().create_timer(duration).timeout
    visible = false
