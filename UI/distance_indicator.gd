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
var fuel
var has_fuel:bool = true
var is_shown:bool = false

signal Max_values(max_height,max_distance,max_velocity)
signal out_of_fuel


func _ready() -> void:
	if Global.jetpack_level <= 0:
		hide()
	if Global.jetpack_level == 1:
		%AnimationPlayer.play("MK1")
	if Global.jetpack_level == 2:
		%AnimationPlayer.play("MK2")
	if Global.jetpack_level == 3:
		%AnimationPlayer.play("MK3")
	if Global.jetpack_level == 4:
		%AnimationPlayer.play("MK4")
	if Global.jetpack_level == 5:
		%AnimationPlayer.play("MK5")


	fuel = Global.jetpack_fuel_level
	%fuel_bar.max_value = Global.jetpack_fuel_level

func _process(delta: float) -> void:
	distance = units_scale * (player.position.x - marker.position.x)
	height = -units_scale * (player.position.y - marker.position.y)
	%Needle.rotation_degrees = clampi((((player.linear_velocity.length() * units_scale)/225 * 226) -133) +10,-133,133)
	%Distance.text = str(distance)
	%Height.text = str(height)
	%Speed.text = ("%0.2f"% (player.linear_velocity.length() * units_scale))
	if Input.is_action_pressed("forward") and is_shown:
		fuel -= 1 * delta
		%fuel_bar.value = fuel
		print(fuel)
	if fuel <= 0:
		out_of_fuel.emit()
	if not started:
		return
	if max_height < height:
		max_height = height
	if max_distance < distance:
		max_distance = distance
	if max_velocity < player.linear_velocity.length() * units_scale:
		max_velocity = player.linear_velocity.length() * units_scale
	
	

func _on_player_death() -> void:
	is_shown = false
	Max_values.emit(max_height,max_distance,max_velocity)


func show_yourself():
	is_shown = true
	if Global.jetpack_level <= 0:
		hide()
	elif Global.jetpack_level == 1:
		%AnimationPlayer.play("MK1")
		show()
	elif Global.jetpack_level == 2:
		%AnimationPlayer.play("MK2")
		show()
	elif Global.jetpack_level == 3:
		%AnimationPlayer.play("MK3")
		show()
	elif Global.jetpack_level == 4:
		%AnimationPlayer.play("MK4")
		show()
	elif Global.jetpack_level == 5:
		%AnimationPlayer.play("MK5")
		show()

#-133 ----> 133

#266
#-133 + (100/225 * 266)


func _on_player_start_ground_bounce() -> void:
	is_shown = false
