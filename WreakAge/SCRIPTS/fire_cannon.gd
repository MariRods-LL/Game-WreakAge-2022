extends KinematicBody2D
var velo = 360

func _ready():
	pass 
	
func _process(delta):
	translate(Vector2(0,-1)* velo * delta)

func _on_Area2D_body_entered(body):
	get_tree()
	

