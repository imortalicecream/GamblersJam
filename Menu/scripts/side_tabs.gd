extends VBoxContainer


func _on_personal_mouse_entered() -> void:
	%personal_sprite.play("default")


func _on_personal_mouse_exited() -> void:
	%personal_sprite.pause()


func _on_jetpack_mouse_entered() -> void:
	%Jetpack_sprite.play("default")


func _on_jetpack_mouse_exited() -> void:
	%Jetpack_sprite.pause()


func _on_speakers_mouse_entered() -> void:
	%Speaker_sprite.play("default")


func _on_speakers_mouse_exited() -> void:
	%Speaker_sprite.pause()


func _on_ready_mouse_entered() -> void:
	%Ready_sprite.play("default")


func _on_ready_mouse_exited() -> void:
	%Ready_sprite.pause()
