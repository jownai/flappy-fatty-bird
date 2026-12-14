extends Button

signal restart


func _on_button_button_down() -> void:
	restart.emit()
