extends KinematicBody2D

onready var anim = $anim
onready var time = $timer
onready var reset_position = global_position

var velo = Vector2()
var gravity = 720
var is_triggered = false
export var reset_timer = 3.0


func _ready():
	 set_physics_process(false)


func _physics_process(delta):
	velo.y += gravity * delta
	position += velo * delta
	
	
func collide_with(collision:  KinematicCollision2D, collider:  KinematicBody2D):
	if !is_triggered:
		is_triggered = true
		anim.play("shake")
		velo = Vector2()

func _on_anim_animation_finished(anim_name):
	set_physics_process(true)
	time.start(reset_timer)


func _on_timer_timeout():
	set_physics_process(false)
	yield(get_tree(), "physics_frame")
	var temp = collision_layer
	collision_layer = 0
	global_position =reset_position
	yield(get_tree(),"physics_frame")
	collision_layer = temp
	is_triggered = false
	$anim.play("on") 
