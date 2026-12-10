extends Node3D
## Handles endless spawning and campaign triggers for each level.

@export var endless_length := 100000.0
@export var spawn_ahead := 70.0
@export var despawn_behind := 45.0
@export var spawn_interval := 1.2
@export var campaign_goal_distance := 500.0
@export var campaign_boss_distance := 420.0

var spawn_timer := 0.0
var rng := RandomNumberGenerator.new()
var enemy_scene := preload("res://scenes/Enemy.tscn")
var player: Node3D
var boss_spawned := false
var completed := false

func _ready() -> void:
    rng.randomize()
    player = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
    if not is_instance_valid(player):
        player = get_tree().get_first_node_in_group("player")
        return

    if GameManager.mode == GameManager.GameMode.SOLO:
        spawn_timer -= delta
        var difficulty := 1.0 + min(GameManager.distance / 500.0, 4.0)
        if spawn_timer <= 0.0:
            spawn_timer = max(spawn_interval / difficulty, 0.35)
            spawn_enemy(int(difficulty))
        cleanup_far_enemies()
    else:
        if GameManager.distance >= campaign_boss_distance and not boss_spawned:
            boss_spawned = true
            spawn_enemy(3, true)
        if GameManager.distance >= campaign_goal_distance and not completed:
            completed = true
            GameManager.complete_campaign_level()

func spawn_enemy(difficulty: int = 1, boss := false) -> void:
    var enemy := enemy_scene.instantiate()
    var forward := -player.global_transform.basis.z
    var side := player.global_transform.basis.x
    var lane := rng.randi_range(-2, 2) * 2.2
    var distance := rng.randf_range(spawn_ahead * 0.75, spawn_ahead * 1.25)
    enemy.global_position = player.global_position + forward * distance + side * lane
    if boss:
        enemy.scale = Vector3(2.2, 2.2, 2.2)
        enemy.set("max_health", 500.0)
        enemy.set("health", 500.0)
        enemy.set("move_speed", 2.8)
        enemy.set("contact_damage", 25.0)
    else:
        enemy.set("max_health", 80.0 + difficulty * 20.0)
        enemy.set("health", 80.0 + difficulty * 20.0)
        enemy.set("move_speed", 3.5 + difficulty * 0.6)
    get_parent().add_child(enemy)

func cleanup_far_enemies() -> void:
    for enemy in get_tree().get_nodes_in_group("enemies"):
        if enemy.global_position.z > player.global_position.z + despawn_behind:
            enemy.queue_free()
