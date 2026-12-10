extends Node2D


func _on_hand_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Fret"):
		pass
