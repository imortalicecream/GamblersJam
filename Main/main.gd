extends Node2D



#cutscene handling stuff goes here :)


func _on_player_death() -> void:
	%EndDay_overlay.Active()


func _on_end_day_overlay_screen_clicked() -> void:
	get_tree().reload_current_scene()


func _on_guitar_minigame_start() -> void:
	await get_tree().create_timer(0.3).timeout
	%Player.process_mode = Node.PROCESS_MODE_INHERIT
	%Player.visible = true
	%Player.apply_central_impulse(Vector2(250000,-250000))
