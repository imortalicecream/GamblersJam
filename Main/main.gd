extends Node2D



#cutscene handling stuff goes here :)


func _on_player_death() -> void:
	%EndDay_overlay.Active()


func _on_end_day_overlay_screen_clicked() -> void:
	get_tree().reload_current_scene()


func _on_guitar_minigame_start() -> void: # when minigame ends
	await  get_tree().create_timer(0.3).timeout
	%Player.process_mode = PROCESS_MODE_INHERIT
	%Player.visible = true
	%Player.apply_central_impulse(Vector2(25000,-25000))
	%Duration_timer.start()
	await get_tree().create_timer(1).timeout
	%distance_indicator.started = true
