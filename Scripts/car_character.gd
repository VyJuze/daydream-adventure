extends CharacterBody2D

var characterVelocity = 200
signal Transition


func _physics_process(_delta):
	if Input.is_action_just_pressed("Up"):
		velocity.y = -100
		velocity.x = 0
	if Input.is_action_just_pressed("Down"):
		velocity.y = 100
		velocity.x = 0
	if Input.is_action_just_pressed("Right"):
		velocity.x = 100
		velocity.y = 0
	if Input.is_action_just_pressed("Left"):
		velocity.x = -100
		velocity.y = 0
	move_and_slide()
		



func _on_area_2d_body_entered(body: Node2D) -> void:
	print("Choque") # Replace with function body.
	set_process(false)
	set_physics_process(false)
	$ExplosionSprite.play("Explosion")
	await get_tree().create_timer(0.7).timeout  # espera que explote
	get_tree().paused = true
	get_tree().change_scene_to_file("res://Scenes/four_special_scene.tscn")






	


	
	
