extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var ani_type = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	#var ani_type = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.animation = ani_type.pick_random()
	$AnimatedSprite2D.play()
	print($AnimatedSprite2D.animation)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	print("超出屏幕")
	queue_free()
	pass # Replace with function body.
