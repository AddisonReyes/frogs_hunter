extends Sprite2D

@onready var _anim: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	_anim.play("fade")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
