extends Control

@export var Distance:int
@export var Altitude:int
@export var Duration:int = 0
@export var Max_speed:int

var on_screen:bool
var values_updated:bool = false

signal screen_clicked
func Active():
	if not values_updated:
		return
	%AnimationPlayer.play("slide_up")
	#actuall Values
	%Distance.text = str(Distance)
	%Altitude.text = str(Altitude)
	%Duration.text = str(Duration)
	%Max_Speed.text = str(Max_speed)
	
	#Cash money values
	var multiplyer = float("%.2f"%(1 + 0.05* Duration/2))
	print(multiplyer)
	var total_money:int = ((Distance/2 + Altitude/2 + Max_speed*1.5) * multiplyer)
	%money_Distance.text = str(Distance/2)
	%money_Altitude.text = str(Altitude/2)
	%money_Duration.text = str(multiplyer, "X")
	%money_Max_Speed.text = str(int(Max_speed*1.5))

	%Total_Earned.text = str(total_money)
	self.visible = true
	on_screen = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next") and on_screen:
		screen_clicked.emit()


#mk1 cost 200 thrust 10000.0
#Mk2 cost     thrust 20000.0



func _on_distance_indicator_max_values(max_height: Variant, max_distance: Variant, max_velocity: Variant) -> void:
	values_updated = true
	Distance = max_distance
	Altitude = max_height
	Max_speed = max_velocity
	Active()


func _on_duration_timer_timeout() -> void:
	if not on_screen:
		Duration += 1
