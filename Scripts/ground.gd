extends Node2D

func _process(delta: float) -> void:
	if GlobalValues.state == GlobalValues.gameState.playing:
		global_position.x += 200 * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	global_position.x -= 1120
