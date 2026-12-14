extends Area2D

signal hit

func body_entered(body):
	hit.emit()
	


func _on_body_entered(body: Node2D) -> void:
	hit.emit()
