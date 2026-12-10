extends Node
## Central game/session manager.
## Keeps mode, score and campaign progress, and handles scene transitions.

enum GameMode { MENU, SOLO, CAMPAIGN }

const SAVE_PATH := "user://campaign_save.json"
const LEVELS := [
    "res://scenes/Level_01.tscn",
    "res://scenes/Level_02.tscn",
    "res://scenes/Level_03.tscn",
]

var mode: GameMode = GameMode.MENU
var score := 0
var kills := 0
var distance := 0.0
var campaign_level := 0
var campaign_max_unlocked := 0
var player: CharacterBody3D

func _ready() -> void:
    load_progress()

func start_solo() -> void:
    mode = GameMode.SOLO
    score = 0
    kills = 0
    distance = 0.0
    get_tree().change_scene_to_file("res://scenes/Level_01.tscn")

func start_campaign() -> void:
    mode = GameMode.CAMPAIGN
    score = 0
    kills = 0
    distance = 0.0
    campaign_level = clamp(campaign_max_unlocked, 0, LEVELS.size() - 1)
    get_tree().change_scene_to_file(LEVELS[campaign_level])

func restart_current() -> void:
    get_tree().reload_current_scene()

func return_to_menu() -> void:
    mode = GameMode.MENU
    get_tree().change_scene_to_file("res://scenes/Main.tscn")

func register_kill() -> void:
    kills += 1
    score += 100

func register_distance(amount: float) -> void:
    distance += amount

func complete_campaign_level() -> void:
    if mode != GameMode.CAMPAIGN:
        return
    campaign_max_unlocked = max(campaign_max_unlocked, campaign_level + 1)
    save_progress()
    if campaign_level + 1 < LEVELS.size():
        campaign_level += 1
        get_tree().change_scene_to_file(LEVELS[campaign_level])
    else:
        return_to_menu()

func save_progress() -> void:
    var data := {"campaign_level": campaign_max_unlocked}
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file:
        file.store_string(JSON.stringify(data))

func load_progress() -> void:
    if not FileAccess.file_exists(SAVE_PATH):
        campaign_max_unlocked = 0
        return
    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if not file:
        return
    var parsed = JSON.parse_string(file.get_as_text())
    if parsed is Dictionary:
        campaign_max_unlocked = clamp(int(parsed.get("campaign_level", 0)), 0, LEVELS.size() - 1)
