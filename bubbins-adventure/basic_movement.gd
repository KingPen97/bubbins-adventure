#Script belongs to AnimatedSprite2D
extends CharacterBody2D

#Set character speed, grab sprite, set random number to 0 to start
@export var speed = 200
@onready var animated_sprite = $AnimatedSprite2D
var step = 0

#Establish velocity vector and the directions it can go
func get_input():
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed

#Generate a random number on each frame (battle starts on 420)
func random_on_step():
	step = randi() % 501
	PlayerStats.num_steps += 1

#Play a different animation and generate a
#new random number for each frame in which an arrow key is pressed
func update_animation():
	#Walk
	if Input.is_action_pressed("ui_down"):
		animated_sprite.play("down_walk")
		random_on_step()
	elif Input.is_action_pressed("ui_right"):
		animated_sprite.play("right_walk")  
		random_on_step()
	elif Input.is_action_pressed("ui_left"):
		animated_sprite.play("left_walk")  
		random_on_step()
	elif Input.is_action_pressed("ui_up"):
		animated_sprite.play("up_walk")  
		random_on_step()
	#Idle
	else:
		animated_sprite.play("idle")
	#After 400 steps, if random number hits 420 or steps >= 100,
	#start the battle scene
	if (step == 420 and PlayerStats.num_steps > 400) or PlayerStats.num_steps >= 1000:
		PlayerStats.in_battle = true
		get_tree().change_scene_to_file("res://battle.tscn")

#Don't move if the player is in a battle, otherwise move
#and call the associated animations!
func _physics_process(__delta):
	if PlayerStats.in_battle == true:
		return
	get_input()
	move_and_slide()
	update_animation()
