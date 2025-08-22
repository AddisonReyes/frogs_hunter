extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var death_audio: AudioStreamPlayer2D = $DeathAudio
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var lily_pad: Sprite2D = $LilyPad

const LILY_PAD_ANIM = preload("res://scenes/lily_pad_anim.tscn")
const SCORE_ANIM = preload("res://scenes/score_anim.tscn")
@onready var timer: Timer = $Timer

var gold_frog: bool = false
var extra_speed: float = 0.0
var speed: float = 32.0
var bullets: int = 0
var score: int = 10


func _ready() -> void:
	var frog_n = randi_range(1, 6)
	speed += randf_range(-6, 6)
	
	match (frog_n):
		1:
			pass
		2:
			sprite_2d.texture = preload("res://assets/sprites/frog2.png")
			gold_frog = false
			bullets = 5
			speed += 6
			score = 15
		3:
			sprite_2d.texture = preload("res://assets/sprites/frog3.png")
			gold_frog = true
			speed += 6
			score = 25
		_:
			pass


func _process(delta: float) -> void:
	var vel = speed + extra_speed
	position.x += vel * delta


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if visible:
		if event is not InputEventMouseButton:
			return
		
		if event.button_index != MOUSE_BUTTON_LEFT and not event.pressed:
			return
		
		if not death_audio.is_playing():
			get_parent().get_parent().score += score
			get_parent().get_parent().bullets += bullets
			death_audio.play()
			
			var entity = SCORE_ANIM.instantiate()
			entity.global_position = global_position
			entity.get_child(0).text = str(score)
			entity.z_index = 2
			
			get_parent().add_child(entity)
			visible = false


func _on_mouse_entered() -> void:
	animation_player.play("mouse_entered")


func _on_mouse_exited() -> void:
	animation_player.pause()
	sprite_2d.modulate = Color(1, 1, 1)
	lily_pad.modulate = Color(1, 1, 1)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	animation_player.play("mouse_entered")


func _on_death_audio_finished() -> void:
	queue_free()


func _on_timer_timeout() -> void:
	var entity = LILY_PAD_ANIM.instantiate()
	entity.global_position = lily_pad.global_position
	entity.z_index = -1
	
	get_parent().add_child(entity)
	timer.start()
