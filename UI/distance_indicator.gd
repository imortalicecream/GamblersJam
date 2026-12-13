extends Control

@export var player : RigidBody2D
@export var marker : Marker2D
@export_range(0,1) var units_scale: float
var distance:int
var height:int

var max_height:int
var max_distance:int
var max_velocity:int

var started:bool = false

signal Max_values(max_height,max_distance,max_velocity)

func _process(delta: float) -> void:
	if not started:
		return
	distance = units_scale * (player.position.x - marker.position.x)
	height = -units_scale * (player.position.y - marker.position.y)
	%Distance.text = str(distance)
	%Height.text = str(height)
	%Speed.text = ("Speed: " + "%0.2f"% (player.linear_velocity.length() * units_scale))
	if max_height < height:
		max_height = height
	if max_distance < distance:
		max_distance = distance
	if max_velocity < player.linear_velocity.length() * units_scale:
		max_velocity = player.linear_velocity.length() * units_scale
	%Needle.rotation_degrees = clampi((((player.linear_velocity.length() * units_scale)/225 * 226) -133) +10,-133,133)

func _on_player_death() -> void:
	Max_values.emit(max_height,max_distance,max_velocity)



#-133 ----> 133

#266
#-133 + (100/225 * 266)
