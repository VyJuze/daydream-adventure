extends Node

var car1 = preload("res://Scenes/Level1/enemy_car_white.tscn")
var car2 = preload("res://Scenes/Level1/enemy_car_blue.tscn")
var car3 = preload("res://Scenes/Level1/enemy_car_red.tscn")
var level = preload("res://Scenes/Level1/level_1.tscn")


func spawn_car1(position: Vector2):
	var car = car2.instantiate()
	car.position = position
	add_child(car)
	
func spawn_car2(position: Vector2):
	var car = car1.instantiate()
	car.position = position
	add_child(car)
	
func spawn_car3(position: Vector2):
	var car = car3.instantiate()
	car.position = position
	add_child(car)


func _on_timer_timeout() -> void:#Timer 1 Blue
	spawn_car1(Vector2(340,0))
	


func _on_timer_2_timeout() -> void:
	spawn_car2(Vector2(640,0))


func _on_timer_3_timeout() -> void:
	spawn_car3(Vector2(940,0))
