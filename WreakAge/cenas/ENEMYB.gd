extends KinematicBody2D

var movendo = true
var gravity =  20 
var velocity = Vector2(0, 0)
var speed = 100 

onready var die = $Timer

var hit = false

func _process(_delta):
	andar()
	detectar()
	
		
func andar():
	velocity.x = -speed if movendo else speed
	velocity.y += gravity
	
	velocity = move_and_slide(velocity, Vector2.UP)

func detectar():
	if not $parede.is_colliding() and is_on_floor():
		movendo = !movendo
		scale.x = -scale.x

func _on_Area2D_body_entered(_area):
	$AudioStreamPlayer.play()
	if  die.is_stopped():
		die.start()
		queue_free()
		
	

