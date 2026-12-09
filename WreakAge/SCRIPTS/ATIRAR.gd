extends KinematicBody2D

var gravity =  20 
var velocity = Vector2(0, 0)
var speed = 100 

func _ready():
	velocity.y -= gravity
