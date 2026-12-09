extends CanvasLayer

onready var changer = get_parent().get_node("transtion_in")

func _ready():
	pass


func _on_TextureButton_pressed():
	$AudioStreamPlayer.play()
	get_tree().change_scene("res://cenas/LEVEL1.tscn")


func _on_TextureButton2_pressed():
	$AudioStreamPlayer.play()
	queue_free()
	get_tree().quit()
	
