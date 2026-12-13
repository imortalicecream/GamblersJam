extends Control
var current_slide = 1

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("next"):
		current_slide += 1
		%AnimationPlayer.play(str(current_slide))
		if current_slide == 5:
			Global.start_cutscene_played = true
			get_tree().change_scene_to_file("uid://bxcl3t6ne54eq")
	
