extends Node2D


func _ready() -> void:
	%Explosion.hide()


func _input(event: InputEvent) -> void:

	pass


func _on_player_guitar_animation_finished() -> void:
	%Player_guitar.play("Roll_Idle")


func start():
		%Explosion.show()
		%Explosion.play("Explode")
		%explosion_sfx.play()
