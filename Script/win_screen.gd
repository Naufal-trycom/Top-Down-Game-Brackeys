extends Control


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _on_play_again_pressed() -> void:
	GameManager.reset_progress()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/game.tscn")


func _on_main_menu_pressed() -> void:
	GameManager.reset_progress()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
