extends Control
## Main menu controller for Solo / Campaign / Exit.

@onready var continue_button: Button = $Center/VBox/ContinueButton
@onready var status_label: Label = $Center/VBox/StatusLabel

func _ready() -> void:
    continue_button.disabled = GameManager.campaign_max_unlocked <= 0
    status_label.text = "Campaign unlocked: %d/3" % (GameManager.campaign_max_unlocked + 1)

func _on_solo_pressed() -> void:
    GameManager.start_solo()

func _on_campaign_pressed() -> void:
    GameManager.start_campaign()

func _on_continue_pressed() -> void:
    GameManager.start_campaign()

func _on_exit_pressed() -> void:
    get_tree().quit()
