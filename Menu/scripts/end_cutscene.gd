extends Control

var current_slide:int = 1


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("next"):
		current_slide += 1
		%AnimationPlayer.play(str(current_slide))


func _on_freeplay_pressed() -> void:
	get_tree().change_scene_to_file("uid://bxcl3t6ne54eq")


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("uid://ckkh6vjs71r1q")
