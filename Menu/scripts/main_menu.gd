extends Control

var credits_shown = false
var can_use_credits:bool = true

var tutorial_active:bool = false
var slide_num:int = 0

func _on_credits_pressed() -> void:
	if credits_shown and can_use_credits:
		%AnimationPlayer.play("credits_hide")
		can_use_credits = false
		credits_shown = false
		await get_tree().create_timer(0.6).timeout
		can_use_credits = true
	elif not credits_shown and can_use_credits:
		can_use_credits = false
		%AnimationPlayer.play("Credits_show")
		credits_shown = true
		await get_tree().create_timer(0.6).timeout
		can_use_credits = true


func _on_start_pressed() -> void:
	if Global.start_cutscene_played == false:
		get_tree().change_scene_to_file("res://cutscene/opening_cutscene.tscn")
	elif Global.start_cutscene_played == true:
		get_tree().change_scene_to_file("res://Main/main.tscn")


func _on_tutorial_pressed() -> void:
	%tutorial_anim.play("appear")
	tutorial_active = true
	slide_num = 1


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("next"):
		slide_num += 1
		if slide_num == 2:
			%tutorial_anim.play("2")
		if slide_num == 3:
			%tutorial_anim.play("3")
		if slide_num == 4:
			%tutorial_anim.play("4")
		if slide_num == 5:
			%tutorial_anim.play("hide")
