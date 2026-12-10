extends Node

var mob_scene = load("res://scene/mob.tscn")
var score = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	$player.hide()
	#newgame()
	pass
func _process(_delta: float) -> void:
	if Input.is_action_pressed("exit_game") :
		get_tree().quit()
	pass
func game_over() -> void:
	$DeftatAudio.play()
	$GameAudio.stop()
	$ScoreTimer.stop()
	$MobTimer.stop()
	#$OverTimer.start()
	$HUD.show_gameover()
	pass
func newgame() -> void :
	get_tree().call_group("mobs","queue_free")
	score = 0;
	$GameAudio.play()
	$player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready?")
func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
	pass
func _on_score_timer_timeout() -> void:
	score+=1
	$HUD.update_score(score)
	pass
func _on_mob_timer_timeout() -> void:
	var rmob = mob_scene.instantiate()
	var mob_position = get_node("MobPath/PathFollow2D")
	mob_position.progress_ratio = randf()
	rmob.position = mob_position.position
	var direction = mob_position.rotation + PI/2
	direction += randf_range(-PI/4,PI/4)
	rmob.rotation = direction
	var velocity = Vector2(randf_range(150,250),0)
	rmob.linear_velocity = velocity.rotated(direction)
	
	add_child(rmob)
	
	
	pass 


func _on_over_timer_timeout() -> void:
	get_tree().quit()
	pass # Replace with function body.


func _on_hud_start_game() -> void:
	newgame()
	
	pass # Replace with function body.
