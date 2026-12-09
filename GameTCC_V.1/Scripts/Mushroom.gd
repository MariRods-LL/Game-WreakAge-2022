extends KinematicBody2D

export var speed = 64
export var health = 1



var velo = Vector2()
var gravity = 1280
var move_direction = 1
var hit = false

func _physics_process(delta: float) -> void:
	
	#inimigo se mover
	velo.x = speed * move_direction
	velo.y += gravity * delta
	velo = move_and_slide(velo)
#	if $raywall.is_colliding():
#		$anim.play("idle")
	if $raywall.is_colliding():
			$texture.flip_h = false
			move_direction = -2
	if $raywall2.is_colliding():
			$texture.flip_h = true
			move_direction = 2


func _set_animation():
	var anim = "run"
	
	if $raywall.is_colliding():
		anim="idle"
	elif velo.x != 0:
		anim ="run"
		
	if hit == true:
		anim = "hit"
	
	if $anim.assigned_animation != anim:
		$anim.play(anim)


func _on_hitbox_body_entered(body):
	hit = true
	health -=1
	body.velo.y -=  300
	yield(get_tree().create_timer(0.2), "timeout")
	hit=false
	if health <1:
		queue_free()
		get_node("hitbox/collision").set_deferred("disabled", true)
