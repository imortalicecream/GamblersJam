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

	#actuall Values
	%Distance.text = str(Distance)
	%Altitude.text = str(Altitude)
	%Duration.text = str(Duration)
	%Max_Speed.text = str(Max_speed)
	
	#Cash money values
	%money_Distance.text = str(Distance/2)
	%money_Altitude.text = str(Altitude/2)
	%money_Duration.text = str(Duration/2)
	%money_Max_Speed.text = str(Max_speed/2)
	
	%Total_Earned.text = str(Distance/2 + Altitude/2 + Duration/2 + Max_speed/2)
	self.visible = true
	on_screen = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next") and on_screen:
		screen_clicked.emit()






func _on_distance_indicator_max_values(max_height: Variant, max_distance: Variant, max_velocity: Variant) -> void:
	values_updated = true
	Distance = max_distance
	Altitude = max_height
	Max_speed = max_velocity
	Active()


func _on_duration_timer_timeout() -> void:
	if not on_screen:
		Duration += 1
