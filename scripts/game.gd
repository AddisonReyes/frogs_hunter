extends Node2D

@onready var bullets_animation_player: AnimationPlayer = $BulletsAnimationPlayer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var score_animation_player: AnimationPlayer = $ScoreAnimationPlayer
@onready var bullets_label: Label = $Interface/VBoxContainer/BulletsLabel
@onready var score_label: Label = $Interface/VBoxContainer/ScoreLabel
@onready var game_over_audio: AudioStreamPlayer2D = $GameOverAudio
@onready var game_over_label: Label = $Interface/GameOverLabel
@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var game_over_timer: Timer = $GameOverTimer
@onready var spawner: Node2D = $Spawner

var game_over: bool = false
var n_timers: int = 1
var bullets: int = 10

var high_score: int = 0
var score: int = 0


func _ready():
	game_over_label.visible = false
	load_data()
	reset_current_score()


func save_data():
	var config = ConfigFile.new()
	config.set_value("game", "current_score", score)
	config.set_value("game", "high_score", high_score)
	config.save("user://game_data.cfg")


func load_data():
	var config = ConfigFile.new()
	var err = config.load("user://game_data.cfg")
	if err == OK:
		score = config.get_value("game", "current_score", 0)
		high_score = config.get_value("game", "high_score", 0)


func update_score(new_score: int):
	score = new_score
	if score > high_score:
		high_score = score
		if not score_animation_player.is_playing():
			score_animation_player.play("high_score")
	save_data()


func reset_current_score():
	score = 0
	save_data()


func _input(event: InputEvent) -> void:
	if not game_over:
		if event.is_action_pressed("pause"):
			get_tree().paused = true
		
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			bullets -= 1


func _process(delta: float) -> void:
	if not game_over:
		canvas_layer.visible = get_tree().paused
		
		score_label.text = "Score: " + str(score)
		bullets_label.text = "Bullets: " + str(bullets)
		
		update_score(score)
		
		if bullets <= 0:
			bullets_animation_player.stop()
			bullets_label.add_theme_color_override("font_colot", Color(1, 0, 0)) 
			game_over_timer.start()
			game_over_audio.play()
			game_over = true
		elif bullets <= 5:
			bullets_animation_player.play("few_bullets")
		elif bullets > 5:
			bullets_animation_player.stop()
			bullets_label.add_theme_color_override("font_colot", Color(1, 1, 1)) 
		
		spawner.extra_speed = score / 6
		if score / 1000 >= n_timers:
			spawner.add_timer()
			n_timers += 1
	else:
		game_over_label.visible = true


func _on_continue_button_pressed() -> void:
	get_tree().paused = false


func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_game_over_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")


func _on_audio_stream_player_2d_finished() -> void:
	audio_stream_player_2d.play()
