extends CharacterBody3D
## Simple chasing enemy. No NavigationMesh is required: it moves directly toward the player.

@export var max_health := 100.0
@export var move_speed := 4.0
@export var contact_damage := 12.0
@export var attack_cooldown := 0.75
@export var gravity := 24.0

var health := 100.0
var attack_timer := 0.0
var player: Node3D

func _ready() -> void:
    add_to_group("enemies")
    health = max_health
    player = get_tree().get_first_node_in_group("player")

func _physics_process(delta: float) -> void:
    attack_timer = max(attack_timer - delta, 0.0)

    if not is_instance_valid(player):
        player = get_tree().get_first_node_in_group("player")
        return

    var to_player := player.global_position - global_position
    to_player.y = 0.0
    if to_player.length() > 0.1:
        velocity.x = to_player.normalized().x * move_speed
        velocity.z = to_player.normalized().z * move_speed
        look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z), Vector3.UP)

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0

    move_and_slide()

    if global_position.distance_to(player.global_position) < 1.65 and attack_timer <= 0.0:
        attack_timer = attack_cooldown
        if player.has_method("take_damage"):
            player.take_damage(contact_damage)

func take_damage(amount: float) -> void:
    health -= amount
    if health <= 0.0:
        GameManager.register_kill()
        queue_free()
