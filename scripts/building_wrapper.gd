
extends Control

@export var building_scene: PackedScene
@export var display_size: Vector2 = Vector2(80, 80)

func _ready():
	custom_minimum_size = display_size

	var building = building_scene.instantiate()
	$building.add_child(building)
