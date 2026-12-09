extends KinematicBody2D
var jm = 2
var UP = Vector2.UP
var  velo = Vector2()
var move_speed = 180
var gravity = 1200
var jump_force = -720
var is_grounded
onready var raycasts = $raycasts

signal change_life(player_health)

var player_health = 3
var max_health = 3

var hit = false


var knockback_dir = 1
var knockback_int = 500

func _ready():
	connect("change_life",get_parent().get_node("HUD1/HBoxContainer/Holder"), "on_change_life")
	emit_signal("change_life",max_health)
	position.x = Global .checkpoint_pos 

func _physics_process(delta: float) -> void:
	#para colocar gravidade 
	velo.y += gravity * delta
	
	_get_input()
	
#para pular
	if Input.is_action_just_pressed("ui_jump") and jm > 0:
		velo.y = jump_force/2 
		jm = -1
	velo= move_and_slide(velo, UP)
	
	is_grounded = _check_is_ground()
	
	_set_animation()

	for platforms in get_slide_count():
		var collision = get_slide_collision(platforms) 
		if collision.collider.has_method("collide_with"):
			collision.collider.collide_with(collision, self)



# Função da movimentação do personagem
func _get_input():
	var move_direction = int(Input.is_action_pressed("move_right")) - int(Input.is_action_pressed("move_left"))
	velo.x = lerp(velo.x, move_speed * move_direction, 0.2)
	
	if move_direction !=0:
		$texture.scale.x = move_direction
		$steps_fx.scale.x = move_direction
		knockback_dir = move_direction



func _input(event: InputEvent)-> void:
	if event.is_action_pressed("ui_jump") && is_grounded:
		velo.y = jump_force/2
func _check_is_ground():
	for raycast in raycasts.get_children():
		if  raycast.is_colliding():
			return true
	
	return false		
	
func _set_animation():
	var anim = "idle"
	$steps_fx.set_emitting(false)
	
	
	if !is_grounded:
		anim="jump"
		$steps_fx.set_emitting(false)
	elif velo.x != 0:
		anim ="run"
		$steps_fx.set_emitting(true)
		
	if velo.y >0 and !is_grounded:
		anim = "fall"
		$steps_fx.set_emitting(false)
		
	if hit == true:
		anim = "hit"
		$steps_fx.set_emitting(false)
	
	if $Anim.assigned_animation != anim:
		$Anim.play(anim)

func knockback():
	if $right.is_colliding():
		velo.x = - knockback_dir * knockback_int
	if $left.is_colliding():
		velo.x = knockback_dir * knockback_int
	velo = move_and_slide(velo)
	
func _on_hrutbox_body_entered(body):
	player_health -=1
	hit = true
	emit_signal("change_life",player_health)
	knockback()
	get_node("hrutbox/collision").set_deferred("disabled", true)
	yield(get_tree().create_timer(0.5), "timeout")
	get_node("hrutbox/collision").set_deferred("disabled", false)
	hit=false
	if player_health < 1:
		queue_free()
		get_tree().reload_current_scene()
#
#func hit_checkpoint():
#	Global.checkpoint_pos = position.x

#
func _on_headCollider_body_entered(body):
	if body.has_method("destroy"):
		body.destroy()
