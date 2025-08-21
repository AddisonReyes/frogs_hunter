extends Node2D


@onready var canvas_layer: CanvasLayer = $CanvasLayer


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = true


func _process(delta: float) -> void:
	canvas_layer.visible = get_tree().paused


func _on_continue_button_pressed() -> void:
	get_tree().paused = false


func _on_exit_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
