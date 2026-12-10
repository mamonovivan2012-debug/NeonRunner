extends Node3D
## Hitscan pistol: a RayCast3D from the first-person camera.
## Infinite ammo by default, with a short fire cooldown.

@export var damage := 35.0
@export var fire_rate := 0.16
@export var range := 120.0

var cooldown := 0.0

@onready var ray: RayCast3D = $RayCast3D
@onready var flash: OmniLight3D = $MuzzleFlash

func _ready() -> void:
    ray.target_position = Vector3(0, 0, -range)
    ray.enabled = true
    flash.visible = false

func _process(delta: float) -> void:
    cooldown = max(cooldown - delta, 0.0)
    if Input.is_action_pressed("fire") and cooldown <= 0.0:
        shoot()
    if flash.visible:
        flash.visible = false

func shoot() -> void:
    cooldown = fire_rate
    ray.force_raycast_update()
    flash.visible = true

    if not ray.is_colliding():
        return

    var hit := ray.get_collider()
    if hit is Node and hit.is_in_group("enemies"):
        if hit.has_method("take_damage"):
            hit.take_damage(damage)
