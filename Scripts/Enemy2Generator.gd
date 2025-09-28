extends Node

var enemy1 = preload("res://Scenes/Level2/malo1.tscn")
var enemy2 = preload("res://Scenes/Level2/malo2.tscn")
var level = preload("res://Scenes/Level2/level_2.tscn")

func spawn_malo1(position: Vector2):
	var malo1 = enemy1.instantiate()
	malo1.position = position
	add_child(malo1)
	
func spawn_malo2(position: Vector2):
	var malo2 = enemy2.instantiate()
	malo2.position = position
	add_child(malo2)
	



func _on_timer_timeout() -> void:#Timer 1 Blue
	spawn_malo1(Vector2(580,0))
	


func _on_timer_2_timeout() -> void:
	spawn_malo2(Vector2(830,0))
