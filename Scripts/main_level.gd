extends Node2D

var pillar: PackedScene = load("res://Scenes/pillar.tscn")
var ground: PackedScene = load("res://Scenes/ground.tscn")
@onready var player: Player = %Player
@onready var ui: CanvasLayer = $UI
@onready var directional_light_2d: DirectionalLight2D = $"BG not canvasitem/Sun/DirectionalLight2D"
@onready var spawn_timer: Timer = $"Spawn timer"
@onready var pillars: Node = $Pillars
@onready var score: Label = $Score/Score
@onready var check_button: CheckButton = $UI/CheckButton
@onready var player_left: Button = $"Player select/Player left"
@onready var player_right: Button = $"Player select/Player right"

func _ready() -> void:
	GlobalValues.state = GlobalValues.gameState.notPlaying
	ui.visible = true
	check_button.button_pressed = SaveManager.data.get("SHADERS", true)
	player.sprite_2d.frame = SaveManager.data.get("SKIN", 0)
	score.text = str(int(SaveManager.getScore()))
	
func _process(delta: float) -> void:
	if GlobalValues.state == GlobalValues.gameState.playing: score.text = str(GlobalValues.score)
	if GlobalValues.state == GlobalValues.gameState.playing:
		player_left.visible = false
		player_right.visible = false
	else:
		match player.sprite_2d.frame:
			0:
				player_left.visible = false
				player_right.visible = true
			3:
				player_left.visible = true
				player_right.visible = false
			_:
				player_left.visible = true
				player_right.visible = true

func _on_spawn_timer_timeout() -> void:
	if GlobalValues.state == GlobalValues.gameState.playing:
		var pillarNode: Area2D
		if GlobalValues.pillars.size() < 3: pillarNode = pillar.instantiate()
		else: 
			pillarNode = GlobalValues.pillars[0]
			GlobalValues.pillars.remove_at(0)
			pillarNode.set_process(true)
		pillarNode.global_position.y = randi_range(-67, 67)
		pillarNode.global_position.x = -((get_window().size.x / get_viewport_transform().get_scale().x)/2)-32
		pillars.add_child(pillarNode)
		pillarNode.body_entered.connect(_on_pillar_body_entered)
		spawn_timer.start()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if GlobalValues.state == GlobalValues.gameState.notPlaying:
			GlobalValues.score = 0
			player.global_position.y = 0
			GlobalValues.state = GlobalValues.gameState.playing
			ui.visible = false
			spawn_timer.start()
			for pillarNode in pillars.get_children():
				pillarNode.global_position.x = (get_window().size.x / get_viewport_transform().get_scale().x)
			SaveManager.data.set("SHADERS", check_button.button_pressed)
			SaveManager.data.set("SKIN", player.sprite_2d.frame)
			SaveManager.saveData()

func _on_pillar_body_entered(body: Node2D):
	if body is Player: lost()

func _on_level_boundries_body_entered(body: Node2D) -> void:
	if body is Player:
		lost()

func lost():
	GlobalValues.state = GlobalValues.gameState.notPlaying
	ui.visible = true
	spawn_timer.stop()
	for pillarNode in pillars.get_children():
		if !GlobalValues.pillars.has(pillarNode):
			pillarNode.set_process(false)
			GlobalValues.pillars.append(pillarNode)
	if SaveManager.saveScore(GlobalValues.score): SfxManager.win.play()
	else: SfxManager.lost.play()

func _on_check_button_toggled(toggled_on: bool) -> void:
	directional_light_2d.visible = toggled_on

func _on_player_right_pressed() -> void:
	player.sprite_2d.frame = clamp(player.sprite_2d.frame+1, 0, 4)
	SfxManager.click.play(.07)

func _on_player_left_pressed() -> void:
	player.sprite_2d.frame = clamp(player.sprite_2d.frame-1, 0, 4)
	SfxManager.click.play(.07)
