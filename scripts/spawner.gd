extends Node2D

const FROG = preload("res://scenes/frog.tscn")


func _on_timer_timeout() -> void:
	var new_frog = FROG.instantiate()
	new_frog.position = Vector2(randf_range(-64, -96), randf_range(64 + 32, 540 - (64 + 32)))
	add_child(new_frog)
