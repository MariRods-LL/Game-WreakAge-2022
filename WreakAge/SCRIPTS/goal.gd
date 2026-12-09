extends Area2D

onready var changer = get_parent().get_node("transtion_in")

export var path : String

var phase : int

func _on_goal_body_entered(_area): 
		Global.phases += 1
		$confetti.emitting = true
		if Global.phases == 1:
			get_tree().change_scene("res://cenas/LEVEL2.tscn")
		if Global.phases == 2:
			get_tree().change_scene("res://cenas/LEVEL3.tscn")
		if Global.phases == 3:
			get_tree().change_scene("res://cenas/LEVEL4.tscn")
		if Global.phases == 4:
			get_tree().change_scene("res://cenas/level_Boss_v2.tscn")
		yield(get_tree().create_timer(1.1), "timeout")
	
func _on_anim_animation_finished(anim_name):
	if anim_name=="pressed":
		$confetti.emitting= false





		
