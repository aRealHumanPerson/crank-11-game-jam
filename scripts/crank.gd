extends Node2D

@onready var label: Label = $Label
@onready var texture_button: TextureButton = $TextureButton
@onready var animation_player: AnimationPlayer = $TextureButton/AnimationPlayer
@onready var explosion_reveal: AnimatedSprite2D = $"Explosion+reveal"


var click_counter = 0
var turnSpeed = 500
# Big amount of just animation variables. Is this the most efficient way? most definitely not. Is this the first solution that came to mind? Yes.
var animation1Played = false
var animation2Played = false
var animation3Played = false
var animation4Played = false
var animation5Played = false
var animation6Played = false
var animation7Played = false
var animation8Played = false
var animation9Played = false
var animation10Played = false
var animation11Played = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = str(int(Events.score))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str(int(Events.score))
	
	# Move the crank (Smoothly)
	if 1 == 1: # for orginization
		if click_counter == 1 and animation1Played == false:
			animation_player.play_section("Turning", 0, 1)
			animation1Played = true
			print(click_counter)
		if click_counter == 2 and animation2Played == false:
			animation_player.play_section("Turning", 1, 2)
			print(click_counter)
			animation2Played = true
		if click_counter == 3 and animation3Played == false:
			animation_player.play_section("Turning", 2, 3)
			print(click_counter)
			animation3Played = true
		if click_counter == 4 and animation4Played == false:
			animation_player.play_section("Turning", 3, 4)
			print(click_counter)
			animation4Played = true
		if click_counter == 5 and animation5Played == false:
			animation_player.play_section("Turning", 4, 5)
			print(click_counter)
			animation5Played = true
		if click_counter == 6 and animation6Played == false:
			animation_player.play_section("Turning", 5, 6)
			print(click_counter)
			animation6Played = true
		if click_counter == 7 and animation7Played == false:
			animation_player.play_section("Turning", 6, 7)
			print(click_counter)
			animation7Played = true
		if click_counter == 8 and animation8Played == false:
			animation_player.play_section("Turning", 7, 8)
			print(click_counter)
			animation8Played = true
		if click_counter == 9 and animation9Played == false:
			animation_player.play_section("Turning", 8, 9)
			print(click_counter)
			animation9Played = true
		if click_counter == 10 and animation10Played == false:
			animation_player.play_section("Turning", 9, 10)
			print(click_counter)
			animation10Played = true
		if click_counter == 11 and animation11Played == false:
			animation_player.play_section("Turning", 10, 18)
			explosion_reveal.play("Explosion")
			Events.score += Events.upTo11Gained
			print(click_counter)
			animation1Played = false
			animation2Played = false
			animation3Played = false
			animation4Played = false
			animation5Played = false
			animation6Played = false
			animation7Played = false
			animation8Played = false
			animation9Played = false
			animation10Played = false
			animation11Played = false
			click_counter = 0
		
		
	



func _on_texture_button_pressed() -> void:
	
	Events.add_score("clicking", 0)
	click_counter += 1
	print(click_counter)
	

	#11: 0
	#10: -28.8
	#9: -57
	#8: -81
	#7: -109
	#6: -134.4
	#5: -169.4
	#4: -195
	#3: -223
	#2: -247.4
	#1: -274.8
	#0: -294.8
