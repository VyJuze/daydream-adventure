extends CharacterBody2D

var characterVelocity = 200
signal Transition


func _physics_process(_delta):
	if Input.is_action_just_pressed("Right"):
		velocity.x = 150
		velocity.y = 0
	if Input.is_action_just_pressed("Left"):
		velocity.x = -150
		velocity.y = 0
	move_and_slide()
		
	var LimiteIzquierdo = $"../MuroIzquierdo".position.x
	var LimiteDerecho = $"../MuroDerecho".position.x
	position.x = clamp(position.x, 370, 910)





func _on_area_2d_body_entered(body: RigidBody2D) -> void:
	print("Choque") # Replace with function body.
	set_process(false)
	set_physics_process(false)
	await get_tree().create_timer(0.7).timeout  # espera que explote
	get_tree().paused = true
	get_tree().change_scene_to_file("res://Scenes/sixth_especial_scene.tscn")

	






	


	
	
