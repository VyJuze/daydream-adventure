extends Node2D


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/first_election.tscn")
 # Replace with function body.
