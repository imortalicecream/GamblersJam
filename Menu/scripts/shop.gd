extends Control


@export var guitar_price:int
@export var 

var jetpack_level:int
var air_resist_level:int
var bouncy_level:int
var guitar_solo_level:int = 5
var speaker_level:int
var jetpack_fuel_level:int

var Money:int

func _on_aerodynamic_hair_mouse_entered() -> void:
	%Descriptor_anim.play("Aero_hair")

func _on_bouncy_suit_mouse_entered() -> void:
	%Descriptor_anim.play("Bouncy_suit")

func _on_cooler_guitar_solo_mouse_entered() -> void:
	%Descriptor_anim.play("guitar_solo")


func _on_cooler_guitar_solo_pressed() -> void:
	if Global.Money >= 4:
		Global.Money -= 4

func _on_aerodynamic_hair_pressed() -> void:
	pass # Replace with function body.

func _on_bouncy_suit_pressed() -> void:
	pass # Replace with function body.






#side tab buttons

func _on_personal_pressed() -> void:
	%Page_reset.play("personal_capabilities")


func _on_jetpack_pressed() -> void:
	pass # Replace with function body.


func _on_speakers_pressed() -> void:
	pass # Replace with function body.


func _on_ready_pressed() -> void:
	pass # Replace with function body.
