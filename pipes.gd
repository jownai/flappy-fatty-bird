extends Area2D
signal mit

func _on_body_entered(body: Node2D):
	if body.name == "bird":
		mit.emit()
		print("HIT") 
