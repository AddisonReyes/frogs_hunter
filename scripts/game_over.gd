extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var score_label: Label = $HBoxContainer/VBoxContainer/ScoreLabel
var high_score: int = 0
var score: int = 0

func _ready():
	load_data()
	
	score_label.text = "Score: " + str(score)
	if score == high_score and high_score > 0:
		animation_player.play("high_score")
		score_label.text = "New high score: " + str(score)


func load_data():
	var config = ConfigFile.new()
	var err = config.load("user://game_data.cfg")
	if err == OK:
		score = config.get_value("game", "current_score", 0)
		high_score = config.get_value("game", "high_score", 0)


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
