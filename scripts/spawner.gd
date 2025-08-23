extends Node2D

const FROG = preload("res://scenes/frog.tscn")
const PROP = preload("res://scenes/prop.tscn")

var extra_speed: float = 0.0


func _ready() -> void:
	var timers = get_child(0)
	
	for timer in timers.get_children():
		timer.wait_time = randf_range(0.6, 6.6)


func _process(delta: float) -> void:
	var children = get_children().slice(1)
	
	for child in children:
		if child is not Sprite2D:
			child.z_index = int(child.global_position.y)
		
		if child.global_position.x > 960 + 32:
			child.queue_free()
			extra_speed -= 0.06


func add_timer():
	var timer = get_child(0).get_child(0)
	var new_timer = timer.duplicate()
	new_timer.wait_time = randf_range(0.6, 6.6)
	get_child(0).add_child(new_timer)


func _on_timer_timeout() -> void:
	if randf_range(0.0, 1.0) < 0.8:
		var entity = FROG.instantiate()
		entity.extra_speed = extra_speed
		entity.position = Vector2(randf_range(-64, -224), randf_range(64 + 32, 540 - (64 + 32)))
		add_child(entity)
	else:
		var entity = PROP.instantiate()
		entity.extra_speed = extra_speed
		entity.position = Vector2(randf_range(-64, -224), randf_range(64 + 32, 540 - (64 + 32)))
		add_child(entity)
