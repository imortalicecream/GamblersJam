extends Control


func _on_exit_pressed() -> void:
	%Exit_popup.show()
	%ColorRect.show()
	


func _on_yes_pressed() -> void:
	get_tree().change_scene_to_file("uid://ckkh6vjs71r1q")


func _on_no_pressed() -> void:
	%Exit_popup.hide()
	%ColorRect.hide()
