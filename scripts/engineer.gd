
extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var crankAccumulator: float = 0.0
var spriteFramesSpeed = 3.0

func _process(delta: float) -> void: # every tick
	var cranksPerSecond: float = Events.engineerCranksPerSecond

	if cranksPerSecond <= 0.0:
		return

	crankAccumulator += delta * cranksPerSecond

	var cranksToAdd: int = int(crankAccumulator)

	if cranksToAdd > 0:
		Events.add_score("engineer", cranksToAdd)
		crankAccumulator -= cranksToAdd
	
	spriteFramesSpeed = Events.engineerCranksPerSecond
	
	# Do the animations and make them faster based on how fast number go up
	animated_sprite_2d.sprite_frames.set_animation_speed("idle", Events.engineerCranksPerSecond/2)

	# 3 fps = 1/second
	# 100 fps = 100/second
