extends Node2D

export var speed = 64
export var health = 4

func _on_Area2D_area_entered(area):
	$hit.play()
	print("hit")
	health -=1
	$anim.play("hit")
	yield(get_tree().create_timer(1.1), "timeout")
	$anim.play("idle")
	$hit.stop()
	if health < 1:
		_boss_Defeat()	

func _boss_Defeat():
	queue_free()
	get_tree().change_scene("res://cenas/scene_win.tscn")



func _on_Area2D2_area_entered(area):
		$anim.play("attack")
