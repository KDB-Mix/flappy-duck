extends Node2D

@export var varient = 0

@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	sprite_2d.frame = varient

func _process(delta: float) -> void:
	if GlobalValues.state == GlobalValues.gameState.playing:
		global_position.x += 20 * (varient+1) * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	global_position.x -= 1080
