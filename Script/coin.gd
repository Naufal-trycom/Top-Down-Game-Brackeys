extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	add_to_group("coins")
	if GameManager.collected_coins.has(str(get_path())):
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	GameManager.collected_coins[str(get_path())] = true
	game_manager.add_point()
	animation_player.play("pickup")
