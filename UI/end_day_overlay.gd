extends Control

@export var Distance:int = 0
@export var Altitude:int = 0
@export var Duration:int = 0
@export var Max_speed:int = 0
@export var bounce:int = 0

var bounce_mult:Array = [1,1,2,2,3,3,4,4,5,5,6]
var total_money:int
var on_screen:bool
var values_updated:bool = false

signal screen_clicked
func Active():
	if not values_updated:
		return
	%AnimationPlayer.play("slide_up")
	#actuall Values
	%Day_label.text = str(Global.current_day)
	%Distance.text = str(Distance)
	%Altitude.text = str(Altitude)
	%bounce_distance.text = str(bounce)
	%Max_Speed.text = str(Max_speed)
	
	#Cash money values
	total_money = (Distance/2 + Altitude*1.5 + Max_speed*1.5 + (bounce * bounce_mult[Global.bouncy_level -1]))
	%money_Distance.text = str(Distance/2)
	%money_Altitude.text = str(int(Altitude*1.5))
	%money_bounce_distance.text = str(bounce * bounce_mult[Global.bouncy_level -1])
	%money_Max_Speed.text = str(int(Max_speed*1.5))

	%Total_Earned.text = str(total_money)
	self.visible = true
	
	%AudioStreamPlayer.play()
	await get_tree().create_timer(1).timeout
	on_screen = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next") and on_screen:
		Global.Money += total_money
		screen_clicked.emit()

func _on_distance_indicator_max_values(max_height: Variant, max_distance: Variant, max_velocity: Variant) -> void:

	Distance = max_distance
	Altitude = max_height
	Max_speed = max_velocity
	if bounce != 0:
		values_updated = true
		Active()


func _on_player_bounce_cord(bounce_distance: Variant) -> void:
	bounce = bounce_distance
	if Distance != 0 and Altitude != 0 and Max_speed != 0:
		values_updated = true
		Active()
