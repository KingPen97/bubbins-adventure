#This is the master template for any enemy. 
class_name EnemyStats
extends Resource

#All enemies have a name, health, attack, luck, associated sprite,
#and a number of xp to gain from their inevitable defeat
@export var enemy_name = "MissingNo."
@export var enemy_max_health = 100
@export var attack = 10
@export var luck = 75
@export var sprite_frames: SpriteFrames
@export var xp_on_win = 25
