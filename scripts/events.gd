# events.gd
extends Node

signal turnPowerUpgraded(power: int)
var score = 0.0
var engineerCranksPerSecond = 1.0
var machineCPS = 8
var hamsterCPS = 47
var templeCPS = 260
var tornadoCPS = 1400
var holeCPS = 7800
var catBreadCPS = 100000
var upTo11Gained = 10.0
var clickUpgradesOwned = 0.0
var machinesOwned = 0.0
var engineersOwned = 0.0
var hamstersOwned = 0.0
var templesOwned = 0.0
var tornadoesOwned = 0.0
var holesOwned = 0.0
var cat_breadOwned = 0.0
var totalAutomaticsOwned = machinesOwned + engineersOwned + hamstersOwned + templesOwned + tornadoesOwned + holesOwned + cat_breadOwned

var clickPower = 1.0
var clickPercentOfAutoCranksPerSecond =  0.0
var automaticEfficiency = 1.0

var totalAutomaticCPSes = (engineerCranksPerSecond * engineersOwned) + (machineCPS * machinesOwned) + (hamsterCPS * hamstersOwned) + (templeCPS * templesOwned) + (tornadoCPS * tornadoesOwned) + (holeCPS * holesOwned) + (catBreadCPS * cat_breadOwned)

#recording variables
var totalClickGain = 0
var totalEngineerGain = 0
var totalMachineGain = 0
var totalHamsterGain = 0
var totalTempleGain = 0
var totalTornadoGain = 0
var totalHoleGain = 0
var totalCat_BreadGain = 0


var engineer_scene = preload("res://scenes/engineer.tscn")
var machine_scene = preload("res://scenes/machine.tscn")
var hamster_scene = preload("res://scenes/hamster.tscn")
var temple_scene = preload("res://scenes/temple.tscn")
var tornado_scene = preload("res://scenes/tornado.tscn")
var hole_scene = preload("res://scenes/hole.tscn")
var cat_bread_scene = preload("res://scenes/cat_bread.tscn")
var building_wrapper_scene = preload("res://scenes/building_wrapper.tscn")

func add_score(typeOfAddition, amountToAdd):
	if typeOfAddition == "clicking":
		score += Events.clickPower + (clickPercentOfAutoCranksPerSecond*(totalAutomaticCPSes/100))
		totalClickGain += Events.clickPower + clickPercentOfAutoCranksPerSecond*(totalAutomaticCPSes/100)
	elif typeOfAddition == "engineer":
		score += amountToAdd * automaticEfficiency
		totalEngineerGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "machine":
		score += amountToAdd * automaticEfficiency
		totalMachineGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "hamster":
		score += amountToAdd * automaticEfficiency
		totalHamsterGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "temple":
		score += amountToAdd * automaticEfficiency
		totalTempleGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "tornado":
		score += amountToAdd * automaticEfficiency
		totalTornadoGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "hole":
		score += amountToAdd * automaticEfficiency
		totalHoleGain += amountToAdd * automaticEfficiency
	elif typeOfAddition == "cat_bread":
		score += amountToAdd * automaticEfficiency
		totalCat_BreadGain += amountToAdd * automaticEfficiency
		
	elif typeOfAddition == "misc":
		score += amountToAdd


func spawn_engineer():
	spawn_building(engineer_scene, "engineerGrid")


func spawn_machine():
	spawn_building(machine_scene, "machineGrid")


func spawn_temple():
	spawn_building(temple_scene, "templeGrid")
	
func spawn_hamster():
	spawn_building(hamster_scene, "hamsterGrid")
	
func spawn_tornado():
	spawn_building(tornado_scene, "tornadoGrid")

func spawn_hole():
	spawn_building(hole_scene, "holeGrid")

func spawn_cat_bread():
	spawn_building(cat_bread_scene, "cat_Bread_Grid")


func spawn_building(scene: PackedScene, grid_name: String):
	var grid = get_tree().current_scene.get_node(
		"autoBuildings/VBoxContainer/" + grid_name
	)

	var wrapper = building_wrapper_scene.instantiate()
	wrapper.building_scene = scene
	wrapper.display_size = Vector2(80, 80)

	grid.add_child(wrapper)

	
func _process(delta: float) -> void:
	var totalAutomaticCPSes = (engineerCranksPerSecond * engineersOwned) + (machineCPS * machinesOwned) + (hamsterCPS * hamstersOwned) + (templeCPS * templesOwned) + (tornadoCPS * tornadoesOwned) + (holeCPS * holesOwned) + (catBreadCPS * cat_breadOwned)
	
	for i in cat_breadOwned:
		clickPower = 1000000*i
	
	# make this the konami code later
	if Input.is_action_pressed("a") and Input.is_action_just_pressed("b"):
		score += 10000000000000
	
	totalAutomaticsOwned = machinesOwned + engineersOwned + hamstersOwned + templesOwned + tornadoesOwned + holesOwned + cat_breadOwned
