extends Control
@export var red_Hex:Color
@export var Grey_hex:Color
@export var Dark_Hex:Color



func _on_area_2d_active_signal() -> void:
	%fret_color.color = red_Hex


func _on_area_2d_disable_signal() -> void:
	%fret_color.color = Dark_Hex


func _on_area_2d_inactive_signal() -> void:
	%fret_color.color = Grey_hex

func make_visible():
	self.show()
