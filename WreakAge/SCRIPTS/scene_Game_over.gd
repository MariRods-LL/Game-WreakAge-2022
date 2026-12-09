extends CanvasLayer


func resetbotao():
	if Input.is_action_pressed("reset level"):
		$AudioStreamPlayer.play()
		if Global.phases == 0:
			get_tree().change_scene("res://cenas/LEVEL1.tscn")
		if Global.phases == 1:
			get_tree().change_scene("res://cenas/LEVEL2.tscn")
		if Global.phases == 2:
			get_tree().change_scene("res://cenas/LEVEL3.tscn")
		if Global.phases == 3:
			get_tree().change_scene("res://cenas/LEVEL4.tscn")
		if Global.phases == 4:
				get_tree().change_scene("res://cenas/level_Boss_v2.tscn")


func _on_btnretry_pressed():
		$AudioStreamPlayer.play()
		if Global.phases == 0:
			get_tree().change_scene("res://cenas/LEVEL1.tscn")
		if Global.phases == 1:
			get_tree().change_scene("res://cenas/LEVEL2.tscn")
		if Global.phases == 2:
			get_tree().change_scene("res://cenas/LEVEL3.tscn")
		if Global.phases == 3:
			get_tree().change_scene("res://cenas/LEVEL4.tscn")
		if Global.phases == 4:
			get_tree().change_scene("res://cenas/level_Boss_v2.tscn")

func _on_btnretry_quit_pressed():
	get_tree().change_scene("res://cenas/Scene_incial.tscn")
