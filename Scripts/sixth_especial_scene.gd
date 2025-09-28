extends Node2D


func _on_timer_timeout() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/seventh_special_scene.tscn")
 # Replace with function body.
