extends Control

@export var player : RigidBody2D
@export var marker : Marker2D
@export_range(0,1) var units_scale: float
var distance:int
var height:int


func _process(delta: float) -> void:
	distance = units_scale * (player.position.x - marker.position.x)
	height = -units_scale * (player.position.y - marker.position.y)
	%Distance.text = ("Distance: " + str(distance) + "M")
	%Height.text = ("Height: " + str(height) + "M")
	%Speed.text = ("Speed: " + "%0.2f"% (player.linear_velocity.length() * units_scale))
