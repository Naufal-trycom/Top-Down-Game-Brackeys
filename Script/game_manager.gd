class_name GameManager
extends Node

static var saved_score: int = 0
static var collected_coins: Dictionary = {}
static var total_coins: int = 0

var score = 0

@onready var score_label: Label = $"../CanvasLayer/Control/ScoreLabel"

static func reset_progress() -> void:
	saved_score = 0
	collected_coins.clear()
	total_coins = 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	score = saved_score
	score_label.text = "Score: " + str(score) + " coins."
	await get_tree().process_frame
	if total_coins == 0:
		total_coins = get_tree().get_nodes_in_group("coins").size()

func add_point():
	score += 1
	saved_score = score
	score_label.text = "Score: " + str(score) + " coins."
	if total_coins > 0 and score >= total_coins:
		_trigger_win()

const WIN_SCREEN_SCENE := preload("res://Scenes/win_screen.tscn")

func _get_next_level_path() -> String:
	var current_path := get_tree().current_scene.scene_file_path
	if current_path == "res://Scenes/game.tscn":
		return "res://Scenes/level_1.tscn"
	elif current_path == "res://Scenes/level_1.tscn":
		return "res://Scenes/level_2.tscn"
	return ""

func _trigger_win() -> void:
	# Tunggu 1 detik agar animasi & SFX koin terakhir selesai terlebih dahulu
	await get_tree().create_timer(1.0).timeout
	get_tree().paused = true
	var canvas_layer := CanvasLayer.new()
	canvas_layer.layer = 10
	canvas_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	var win_screen := WIN_SCREEN_SCENE.instantiate()
	win_screen.next_level_scene = _get_next_level_path()
	canvas_layer.add_child(win_screen)
	get_tree().current_scene.add_child(canvas_layer)
