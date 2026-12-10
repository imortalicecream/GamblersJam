extends Node2D



#cutscene handling stuff goes here :)


func _on_player_death() -> void:
	%EndDay_overlay.Active()


func _on_end_day_overlay_screen_clicked() -> void:
	get_tree().reload_current_scene()
