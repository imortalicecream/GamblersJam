extends Node2D



#cutscene handling stuff goes here :)

func _ready() -> void:
	%Player.visible = false
	%Player.pause()
	%Explosion.hide()

func _on_player_death() -> void:
	%EndDay_overlay.Active()


func _on_end_day_overlay_screen_clicked() -> void:
	get_tree().reload_current_scene()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next"):
		
		%Explosion.show()
		%Explosion.play("Explode")
		await get_tree().create_timer(0.5).timeout
		%Player.process_mode = Node.PROCESS_MODE_INHERIT
		%Player.visible = true
		%Player.apply_central_impulse(Vector2(7000,-7000))
