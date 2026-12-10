extends Area2D

signal disable_signal
signal active_signal
signal inactive_signal

@export var parent:Control

func diasable():
	disable_signal.emit()

func active():
	active_signal.emit()

func inactive():
	inactive_signal.emit()

func return_fret():
	return parent
	
