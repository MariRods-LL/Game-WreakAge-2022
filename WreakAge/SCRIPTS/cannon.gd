extends KinematicBody2D
const FIRE = preload("res://cenas/fire_cannon.tscn")

func _on_Area2D_area_entered(body):
			$AudioStreamPlayer2D.play()
			var fire = FIRE.instance()
			get_parent().add_child(fire)
			yield(get_tree().create_timer(1.1), "timeout")
			fire.global_position = global_position + Vector2(0, -30)
			$anim.play("attack")

