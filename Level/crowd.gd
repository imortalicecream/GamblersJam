extends Node2D

var crowd_surfing:bool = false
var crowd_strong:bool = false
var crowd_weak:bool = false
var player: RigidBody2D = null

@export var weak_crowd_forward:float
@export var weak_crowd_up:float = 50000.0
@export var strong_crowd_forward:float
@export var strong_crowd_up:float = 1000000.0

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	if player == null:
		return
	if crowd_weak:
		player.linear_velocity.y -= weak_crowd_up * delta
		
	#elif crowd_strong:
		#player.apply_central_impulse(Vector2(0,strong_crowd_up/player.linear_velocity.y) * delta)



func _on_weak_crowd_area_entered(area: Area2D) -> void:
	player = area.get_tree().get_first_node_in_group("player")
	crowd_weak = true

func _on_weak_crowd_area_exited(area: Area2D) -> void:
	if player != null:
		player = null
		crowd_weak = false
		
		

func _on_strong_crowd_area_entered(area: Area2D) -> void:
	crowd_strong = true
	if player == null:
		player = area.get_tree().get_first_node_in_group("player")

func _on_strong_crowd_area_exited(area: Area2D) -> void:
	pass
	#crowd_strong = false
	#if player != null:
		#player.apply_central_impulse(Vector2(0,player.linear_velocity.y/ strong_crowd_up ))
	if crowd_weak:
		return
	player = null
