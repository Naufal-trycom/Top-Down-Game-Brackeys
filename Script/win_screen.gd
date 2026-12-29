extends Control

var next_level_scene: String = ""

@onready var next_level_button: Button = $NextLevel


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if next_level_button:
		next_level_button.visible = next_level_scene != ""


func _on_next_level_pressed() -> void:
	if next_level_scene != "":
		GameManager.reset_progress()
		get_tree().paused = false
		get_tree().change_scene_to_file(next_level_scene)


func _on_play_again_pressed() -> void:
	GameManager.reset_progress()
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	GameManager.reset_progress()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
