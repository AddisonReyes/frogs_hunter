extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var lily_pad: Sprite2D = $LilyPad

var gold_frog: bool = false
var speed: float = 32.0
var bullets: int = 0
var score: int = 10


func _ready() -> void:
	var frog_n = randi_range(1, 3)
	
	match (frog_n):
		1:
			pass
		2:
			sprite_2d.texture = preload("res://assets/sprites/frog2.png")
			gold_frog = false
			bullets = 5
			score = 15
		3:
			sprite_2d.texture = preload("res://assets/sprites/frog3.png")
			gold_frog = true
			score = 25
		_:
			pass


func _process(delta: float) -> void:
	position.x += speed * delta


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is not InputEventMouseButton:
		return
	
	if event.button_index != MOUSE_BUTTON_LEFT and not event.pressed:
		return
	
	get_parent().get_parent().score += score
	get_parent().get_parent().bullets += bullets
	queue_free()


func _on_mouse_entered() -> void:
	animation_player.play("mouse_entered")


func _on_mouse_exited() -> void:
	animation_player.pause()
	sprite_2d.modulate = Color(1, 1, 1)
	lily_pad.modulate = Color(1, 1, 1)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	animation_player.play("mouse_entered")
