extends Node2D


func _ready() -> void:
	%Player.visible = false
	%Player.pause()
	%Explosion.hide()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("next"):
		%Explosion.show()
		%Explosion.play("Explode")
		await get_tree().create_timer(0.3).timeout
		%Player.process_mode = Node.PROCESS_MODE_INHERIT
		%Player.visible = true
		%Player.apply_central_impulse(Vector2(250000,-250000))
