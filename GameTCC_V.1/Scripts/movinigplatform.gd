extends Node2D

onready var platform = $platform      
onready var tween = $tween

export var speed = 3.0
export var horizontal = true
export var distance = 192

var follow = Vector2()

const wait_duration = 1.0

func _ready():
	_start_tween()

func _start_tween():
	var move_direction = Vector2.RIGHT * distance if horizontal else Vector2.UP * distance
	var duration = move_direction.length() / float(speed * 16)
	tween.interpolate_property(
		platform,"position",Vector2(), move_direction, duration, 
		Tween.TRANS_LINEAR,Tween.EASE_IN_OUT,wait_duration
	)
	tween.interpolate_property(
		platform,"position", move_direction,Vector2(), duration, 
		Tween.TRANS_LINEAR,Tween.EASE_IN_OUT, duration * wait_duration + 2
	)
	tween.start()

func _physics_process(delta):
	platform.position = platform.position.linear_interpolate(follow, 0.05)
