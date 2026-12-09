extends Area2D

func _on_Area2D_body_entered(body):
	
	if body.name == "Player":
		$anima.play("coleta")
		queue_free()
	else:
		$anima.play("parado")
