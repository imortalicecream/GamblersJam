extends Node2D

signal crowd_entered
var crowd_surfing:bool = false
var crowd_strong:bool = false
var player: RigidBody2D

@export var weak_crowd_forward:float
@export var weak_crowd_up:float
@export var strong_crowd_forward:float
@export var strong_crowd_up:float

@export var player_node:PackedScene

func _physics_process(delta: float) -> void:
	if player == null:
		return
	if not crowd_strong:
		player.linear_velocity += Vector2(weak_crowd_forward, -weak_crowd_up)
		player.linear_damp = 0.4
	elif crowd_strong:
		player.linear_velocity += Vector2(strong_crowd_forward, -strong_crowd_up)

func _on_weak_crowd_area_entered(area: Area2D) -> void:
	player = area.get_tree().get_first_node_in_group("player")
	crowd_surfing = true

func _on_weak_crowd_area_exited(area: Area2D) -> void:
	if player != null:
		player.linear_damp = 0.01
		player = null
	

func _on_strong_crowd_area_entered(area: Area2D) -> void:
	crowd_strong = true

func _on_strong_crowd_area_exited(area: Area2D) -> void:
	crowd_strong = false
