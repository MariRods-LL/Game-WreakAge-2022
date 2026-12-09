extends Area2D

func _on_fall_zone_body_entered(body):
	get_tree().reload_current_scene()
#	get_tree().change_scene("res://Scripts/level_01.tscn") --- para mudar de cena
