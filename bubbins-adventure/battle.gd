#Applies to the entire battle scene
extends Control

#The message UI is called messages
@onready var messages = $Menu/Messages

#The enemy AnimatedSprite2D itself
@onready var animated_sprite = $Enemy

#TODO: Random enemy, hardcoding for now
var enemy = load("res://TRUMP_ENEMY.tres")

#Enemy stats
var enemy_hp = enemy.enemy_max_health
var enemy_name = enemy.enemy_name
var enemy_attack = enemy.attack
var enemy_luck = enemy.luck
var xp_gain = enemy.xp_on_win
var enemy_sprite = enemy.sprite_frames

#Flee and fight buttons, health bars
@onready var flee = $Menu/Flee
@onready var fight = $Menu/Fight
@onready var enemy_health_bar = $Menu/EnemyHealthBar
@onready var player_health_bar = $Menu/PlayerHealthBar

#Set PlayerStats.steps to zero, feeds Enemy
#its moving sprite, and starts the battle
func _ready() -> void:
	PlayerStats.num_steps = 0
	animated_sprite.sprite_frames = enemy_sprite
	enemy_health_bar.max_value = enemy.enemy_max_health
	enemy_health_bar.value = enemy_hp
	player_health_bar.max_value = PlayerStats.max_health
	player_health_bar.value = PlayerStats.health
	animated_sprite.play("idle")
	start_battle()

#Show and enable fight and flee menu options
func show_buttons(choice: bool):
	if choice == false:
		flee.visible = false
		flee.disabled = true
		fight.visible = false
		fight.disabled = true
	if choice == true:
		flee.visible = true
		flee.disabled = false
		fight.visible = true
		fight.disabled = false

#Text is typed character-by-character followed by a short wait
func typewriter(text: String, wait: float) -> void:
	messages.clear()
	messages.text = text
	messages.visible_characters = 0
	var num_chars = messages.get_total_character_count()
	for i in range (num_chars + 1):
		messages.visible_characters = i
		await get_tree().create_timer(0.05).timeout
	await get_tree().create_timer(wait).timeout

#Hide the buttons, show enemy, and print the start message, then move on
func start_battle():
	show_buttons(false)
	await typewriter("%s wants to fight!" % [enemy_name], 1.0)
	main_loop()

#Player chooses what to do
func main_loop():
	await typewriter("What would you like to do?", 1.0)
	show_buttons(true)

#Player chooses to fight, possibly inflicting damage or whiffing it
func _on_fight_pressed() -> void:
	show_buttons(false)
	var player_roll = randi() % 100
	await typewriter("Bubbins threw a haymaker!", 1.0)
	if player_roll < (100 - PlayerStats.luck):
		await typewriter("But, it failed!", 1.0)
	else:
		await typewriter("It landed for %d damage!" % [PlayerStats.attack], 1.0)
		enemy_hp -= PlayerStats.attack
		enemy_health_bar.value = enemy_hp
		await typewriter("%s's HP: %d" % [enemy_name, enemy_hp], 1.0)
	if enemy_hp <= 0:
		await typewriter("%s fucking died!!" % [enemy_name], 1.0)
		exit()
		return
	enemy_turn()

#Enemy retaliates, possibly inflicting damage or whiffing it
func enemy_turn():
	await typewriter("%s attacked!" % [enemy_name], 1.0)
	var enemy_roll = randi() % 100
	if enemy_roll < 100 - enemy_luck:
		await typewriter("It fucking missed!! HAHAHAHA!!", 1.0)
	else:
		await typewriter("It hit for %d damage!" % [enemy_attack], 1.0)
		PlayerStats.health -= enemy_attack
		player_health_bar.value = PlayerStats.health
		await typewriter("Bubbins' HP: %d" % [PlayerStats.health], 1.0)
	if PlayerStats.health <= 0:
		await typewriter("...You've met with a terrible fate, haven't you?", 1.0)
		get_tree().quit()
	main_loop()

#Player chooses to flee, sacrificing honor for survival
func _on_flee_pressed() -> void:
	show_buttons(false)
	await typewriter("Bubbins fled! What a pussy!", 1.0)
	PlayerStats.in_battle = false
	get_tree().change_scene_to_file("res://overworld.tscn")

func exit():
	PlayerStats.in_battle = false
	get_tree().change_scene_to_file("res://overworld.tscn")
