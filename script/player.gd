extends Area2D
@export var speed = 400
signal hit
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func start(pos):
	position = pos
	show()
	get_node("CollisionShape2D").disabled = false

func _process(delta: float) -> void :
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_up"):
		velocity.y=-1
	if Input.is_action_pressed("move_down"):
		velocity.y=1
	if Input.is_action_pressed("move_left"):
		velocity.x=-1
	if Input.is_action_pressed("move_right"):
		velocity.x=1
	velocity = velocity.normalized() * speed
	var ani = get_node("AnimatedSprite2D")
	if velocity.length() > 0:
		ani.play()
	else :
		ani.stop()
	position += velocity * delta 
	if velocity.x !=0:
		ani.animation = "walk"
		ani.flip_v = false
		ani.flip_h = velocity.x<0
	else :
		ani.animation = "up"
		ani.flip_v = velocity.y > 0
	pass


func _on_body_entered(body: Node2D) -> void:
	hide()
	hit.emit()
	get_node("CollisionShape2D").set_deferred("disabled",true)
	pass # Replace with function body.
