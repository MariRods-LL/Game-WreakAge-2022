extends Area2D

onready var changer = get_parent().get_node("transtion_in")

export var path : String

func _ready():
	pass 



func _on_goal_body_entered(body):
	if body.name == "Player":
		print("passed")
		$confetti.emitting = true
		$anim.play("pressed")
		$collision.queue_free()
		changer.change_scene(path)
		Global.checkpoint_pos = 0
		


func _on_anim_animation_finished(anim_name):
	if anim_name=="pressed":
		$confetti.emitting= false
