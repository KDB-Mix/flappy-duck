extends Area2D

func _process(delta: float) -> void:
	if GlobalValues.state == GlobalValues.gameState.playing:
		global_position.x += 200 * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if !GlobalValues.pillars.has(self): GlobalValues.pillars.append(self)
	set_process(false)

func _on_score_area_body_entered(body: Node2D) -> void:
	if body is Player:
		GlobalValues.score += 1
