
extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var crankAccumulator: float = 0.0
var spriteFramesSpeed = 3.0

func _process(delta: float) -> void: # every tick
	var cranksPerSecond: float = Events.hamsterCPS

	if cranksPerSecond <= 0.0:
		return

	crankAccumulator += delta * cranksPerSecond

	var cranksToAdd: int = int(crankAccumulator)

	if cranksToAdd > 0:
		Events.add_score("hamster", cranksToAdd)
		crankAccumulator -= cranksToAdd
	
	spriteFramesSpeed = Events.hamsterCPS
	
	# Do the animations and make them faster based on how fast number go up
	animated_sprite_2d.sprite_frames.set_animation_speed("idle", Events.hamsterCPS/4)


	# 3 fps = 1/second
	# 100 fps = 100/second
