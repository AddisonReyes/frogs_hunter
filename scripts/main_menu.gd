extends Control

@onready var high_score_label: Label = $HBoxContainer/VBoxContainer/HighScoreLabel
var high_score: int = 0

func _ready() -> void:
	var config = ConfigFile.new()
	var err = config.load("user://game_data.cfg")
	if err == OK:
		high_score = config.get_value("game", "high_score", 0)
	
	high_score_label.text = ""
	if high_score >= 1:
		high_score_label.text = "High score: " + str(high_score)


func _on_play_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/game.tscn")
