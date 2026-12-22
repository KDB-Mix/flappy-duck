class_name Player
extends CharacterBody2D

const JUMP_VELOCITY = -300.0
@onready var sprite_2d: Sprite2D = $Sprite2D

func _physics_process(delta: float) -> void:
	if GlobalValues.state == GlobalValues.gameState.playing:
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		SfxManager.jump.play(.06)
	if GlobalValues.state == GlobalValues.gameState.playing:
		move_and_slide()
	
func _process(delta: float) -> void:
	rotation = deg_to_rad(-velocity.y)/5
	rotation = clamp(rotation, -PI/3, PI/4)
