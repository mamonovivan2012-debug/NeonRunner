extends Area3D
## Optional reusable trigger for campaign events.

@export_multiline var message := "Incoming!"
@export var one_shot := true

var triggered := false

func _on_body_entered(body: Node3D) -> void:
    if triggered and one_shot:
        return
    if not body.is_in_group("player"):
        return
    triggered = true
    var label := get_tree().get_first_node_in_group("dialogue")
    if label and label.has_method("show_message"):
        label.show_message(message)
