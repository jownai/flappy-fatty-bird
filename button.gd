
extends Button

signal restart





func _on_focus_entered() -> void:
	restart.emit()
