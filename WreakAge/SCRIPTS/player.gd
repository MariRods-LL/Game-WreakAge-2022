extends KinematicBody2D

const UP = Vector2(0, -1)
var velo = Vector2()
var speed = 250

var jump = 400
var gravity = 20
var cp = 0 # cp contador de pulos
var mp = 2 # maestria de pulo

signal change_life(player_health)
var player_health = 3
var max_health = 3
var hit = false

onready var invencibilidade = $Timer

func _physics_process(_delta):
	velo.y += gravity
	
	# Andar
	
	if Input.is_action_pressed("esquerda"):
		velo.x =- speed
		$AnimatedSprite.play("andar")
		$AnimatedSprite.flip_h = true
	elif Input.is_action_pressed("direita"):
		velo.x = speed
		$AnimatedSprite.play("andar")
		$AnimatedSprite.flip_h = false
	else:
		velo.x = 0
		$AnimatedSprite.stop()
		$AnimatedSprite.play("idle")
	
	if Input.is_action_just_pressed("reset"):
		get_tree().reload_current_scene()
	#Pulo
		
	if is_on_floor() and cp!=0:
		cp = 0
	
	if cp<mp:
		if Input.is_action_just_pressed("pulo"):
			velo.y =- jump
			cp += 1
			$pulo.play()
			
	velo =  move_and_slide(velo, UP)
	
	if velo.y <0 and not is_on_floor():
		$AnimatedSprite.play("pular")
	
	if velo.y >0 and not is_on_floor():
		$AnimatedSprite.play("cair")
	
	for platforms in get_slide_count():
		var collision = get_slide_collision(platforms) 
		if collision.collider.has_method("collide_with"):
			collision.collider.collide_with(collision, self)

func _on_HURTBOX_area_entered(_area):
	$dano.play()
	if  invencibilidade.is_stopped():
		invencibilidade.start()
		player_health -=1
		$AnimatedSprite.play("hit")
		yield(get_tree().create_timer(0.2), "timeout")
		$AnimatedSprite.play("idle")
		emit_signal("change_life",player_health)
		$dano.stop()
	
	
	if player_health < 1:
		$morte.play()
		queue_free()
		get_tree().change_scene("res://cenas/scene_Game_over.tscn")

func _ready():
	connect("change_life",get_parent().get_node("HUD/HBoxContainer/holder"), "on_change_life")
	emit_signal("change_life",max_health)

func _on_Area2D_area_entered(_area):
	velo.y =- 300
	$KILL.play()
