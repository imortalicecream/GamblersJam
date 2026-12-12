extends Node2D

var extreme_drag:bool = false


#cutscene handling stuff goes here :)


func _on_player_death() -> void:
	%EndDay_overlay.Active()


func _on_end_day_overlay_screen_clicked() -> void:
	get_tree().reload_current_scene()


func _on_guitar_minigame_start(no_correct) -> void: # when minigame ends
	await  get_tree().create_timer(0.3).timeout
	%Player.process_mode = PROCESS_MODE_INHERIT
	%Player.visible = true
	var mult = (1 + no_correct * 0.1)
	%Player.apply_central_impulse(Vector2(mult * Global.boom_force,mult * -Global.boom_force))
	%Start_drag.start()
	await get_tree().create_timer(1.5).timeout
	%distance_indicator.started = true


func _on_start_drag_timeout() -> void:
	%Drag_timer.start()
	
	if extreme_drag:
		%Player.extreme_drag = true
	extreme_drag = true
