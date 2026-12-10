extends CanvasLayer
## Lightweight HUD updater.

@onready var stats: Label = $Stats
@onready var mode_label: Label = $Mode

func _process(_delta: float) -> void:
    stats.text = "Distance: %dm   Kills: %d   Score: %d" % [
        roundi(GameManager.distance),
        GameManager.kills,
        GameManager.score
    ]
    mode_label.text = "SOLO" if GameManager.mode == GameManager.GameMode.SOLO else "CAMPAIGN"
