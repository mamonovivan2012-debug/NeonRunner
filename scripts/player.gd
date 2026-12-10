extends CharacterBody3D
## First-person runner controller using CharacterBody3D + move_and_slide.

@export var walk_speed := 8.0
@export var run_speed := 13.0
@export var acceleration := 24.0
@export var gravity := 24.0
@export var jump_velocity := 8.0
@export var mouse_sensitivity := 0.0025
@export var max_health := 100.0

var health := 100.0
var yaw := 0.0
var pitch := 0.0
var auto_run := true
var can_control := true
var last_position := Vector3.ZERO

@onready var camera: Camera3D = $Head/Camera3D
@onready var health_label: Label = get_node_or_null("../UI/HealthLabel")

func _ready() -> void:
    health = max_health
    last_position = global_position
    Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseMotion and can_control:
        yaw -= event.relative.x * mouse_sensitivity
        pitch = clamp(pitch - event.relative.y * mouse_sensitivity, deg_to_rad(-80.0), deg_to_rad(80.0))
        rotation.y = yaw
        camera.rotation.x = pitch
    elif event.is_action_pressed("toggle_run"):
        auto_run = not auto_run
    elif event.is_action_pressed("pause_game"):
        toggle_pause()

func _physics_process(delta: float) -> void:
    if not can_control:
        return

    var input_2d := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction := (transform.basis * Vector3(input_2d.x, 0.0, input_2d.y)).normalized()

    # Auto-run keeps the player moving forward. WASD can add steering.
    if auto_run:
        direction = (direction + -transform.basis.z).normalized()

    var target_speed := run_speed if auto_run else walk_speed
    if Input.is_action_pressed("move_forward"):
        target_speed = run_speed

    var target_velocity := direction * target_speed
    velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    move_and_slide()

    var moved := global_position.distance_to(last_position)
    if moved > 0.0:
        GameManager.register_distance(moved)
    last_position = global_position

    if health_label:
        health_label.text = "HP: %d" % roundi(health)

func take_damage(amount: float) -> void:
    health = max(health - amount, 0.0)
    if health <= 0.0:
        can_control = false
        Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
        await get_tree().create_timer(1.0).timeout
        GameManager.restart_current()

func toggle_pause() -> void:
    get_tree().paused = not get_tree().paused
    Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE if get_tree().paused else Input.MOUSE_MODE_CAPTURED)
