extends Node2D

var crowd_surfing:bool = false
var crowd_strong:bool = false
var player: RigidBody2D

@export var weak_crowd_forward:float
@export var weak_crowd_up:float = 50000.0
@export var strong_crowd_forward:float
@export var strong_crowd_up:float = 1000000.0

func _physics_process(delta: float) -> void:
	if player == null:
		return
	var linear_x = player.linear_velocity.x
	if not crowd_strong:
		if player.linear_velocity.x < 0:
			linear_x = player.linear_velocity.x * -1
		player.apply_central_force(Vector2(-weak_crowd_forward/linear_x,-weak_crowd_up) * delta)
		
	elif crowd_strong:
		player.apply_central_force(Vector2(0,-strong_crowd_up) * delta)



func _on_weak_crowd_area_entered(area: Area2D) -> void:
	player = area.get_tree().get_first_node_in_group("player")
	crowd_surfing = true

func _on_weak_crowd_area_exited(area: Area2D) -> void:
	if player != null:
		player = null
		crowd_strong = false

func _on_strong_crowd_area_entered(area: Area2D) -> void:
	crowd_strong = true
	if player == null:
		player = area.get_tree().get_first_node_in_group("player")
	player.apply_central_impulse(Vector2(0, strong_crowd_up/ player.linear_velocity.y))

func _on_strong_crowd_area_exited(area: Area2D) -> void:
	crowd_strong = false
