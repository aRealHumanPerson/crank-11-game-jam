extends Control

@export var item_scene: PackedScene

@onready var box_upgrades: GridContainer = $ScrollContainer/boxUpgrades

var upgradeRequirements = [1, 5, 25, 50, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600]
var upgradeCostMultipliers = [10, 50, 500, 50000, 5000000, 500000000, 500000000000, 500000000000000, 500000000000000000, 5000000000000000000, 5000000000000000000, 6000000000000000000, 7000000000000000000, 8000000000000000000, 9999999900000000000]
# Upgrade levels
var crankedTo11Upgrades = 0
var engineerUpgrades = 0
var tornadoUpgrades = 0
var machineUpgrades = 0
var hamsterUpgrades = 0
var templeUpgrades = 0
var holeUpgrades = 0
var cat_BreadUpgrades = 0
var allBuildingsUpgrades = 0

func add_item(tooltip: String, texture: Texture2D, effects: Array, cost: int):
	var new_item = item_scene.instantiate()

	box_upgrades.add_child(new_item)

	new_item.setup(tooltip, texture, effects, cost)

# Clicking upgrades
func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if Events.clickUpgradesOwned > upgradeRequirements[crankedTo11Upgrades] and crankedTo11Upgrades < 15:
		add_item(
			"Doubles the bonus given when the 
			dial is \"Cranked to 11\". ",
			preload("res://sprites/upgradeImages/crank on da fuego.png"),
			[
				{
					"target": Events,
					"variable": "upTo11Gained",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[crankedTo11Upgrades] * 50))
		crankedTo11Upgrades += 1

	if Events.engineersOwned > upgradeRequirements[engineerUpgrades] and engineerUpgrades < 15:
		add_item(
			"Doubles the efficiency of your engineers by giving them some energy drinks!",
			preload("res://sprites/upgradeImages/engineer on fiyah.png"),
			[
				{
					"target": Events,
					"variable": "engineerCranksPerSecond",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[engineerUpgrades] * 100))
		engineerUpgrades += 1
	
	if Events.machinesOwned > upgradeRequirements[machineUpgrades] and machineUpgrades < 15:
		add_item(
			"Doubles the efficiency of your machines by oiling their gears.",
			preload("res://sprites/upgradeImages/machina on fire.png"),
			[
				{
					"target": Events,
					"variable": "machineCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[machineUpgrades] * 1100))
		machineUpgrades += 1
	
	
	if Events.hamstersOwned > upgradeRequirements[hamsterUpgrades] and hamsterUpgrades < 15:
		add_item(
			"Doubles the efficiency of your hamsters by giving them enhanced feed.",
			preload("res://sprites/upgradeImages/hamper weel on fire.png"),
			[
				{
					"target": Events,
					"variable": "hamsterCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[hamsterUpgrades] * 12000))
		hamsterUpgrades += 1

	if Events.templesOwned > upgradeRequirements[templeUpgrades] and templeUpgrades < 15:
		add_item(
			"Doubles the efficiency of your temples by buying better offerings.",
			preload("res://sprites/upgradeImages/temple of koolaid but evaporating.png"),
			[
				{
					"target": Events,
					"variable": "templeCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[templeUpgrades] * 130000))
		templeUpgrades += 1

	if Events.tornadoesOwned > upgradeRequirements[tornadoUpgrades] and tornadoUpgrades < 15:
		add_item(
			"Doubles the efficiency of your tornadoes by making them faster... somehow?.",
			preload("res://sprites/upgradeImages/tonrando on fire.png"),
			[
				{
					"target": Events,
					"variable": "tornadoCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[tornadoUpgrades] * 1400000))
		tornadoUpgrades += 1

	if Events.holesOwned > upgradeRequirements[holeUpgrades] and holeUpgrades < 15:
		add_item(
			"Feed your black holes entire galaxies to double their efficiency.",
			preload("res://sprites/upgradeImages/black hole but on fire.png"),
			[
				{
					"target": Events,
					"variable": "holeCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[holeUpgrades] * 20000000))
		holeUpgrades += 1
	
	if Events.cat_breadOwned > upgradeRequirements[cat_BreadUpgrades] and cat_BreadUpgrades < 15:
		add_item(
			"Applies a new layer of butter to the toast.",
			preload("res://sprites/upgradeImages/fooooego.png"),
			[
				{
					"target": Events,
					"variable": "catBreadCPS",
					"operation": "*",
					"value": 2
				},
			],
			(upgradeCostMultipliers[cat_BreadUpgrades] * 330000000))
		cat_BreadUpgrades += 1
		
	if (Events.totalAutomaticsOwned/7) > upgradeRequirements[allBuildingsUpgrades] and allBuildingsUpgrades < 15:
		add_item(
			"Increases efficiency of EVERY SINGLE MACHINE!!! By 5%.",
			preload("res://sprites/upgradeImages/NO YOU'RE SUPPOSED TO OBEY ME! the 7 rotating buildings.png"),
			[
				{
					"target": Events,
					"variable": "automaticEfficiency",
					"operation": "+",
					"value": 0.05
				},
			],
			(upgradeCostMultipliers[cat_BreadUpgrades] * 330000000))
		allBuildingsUpgrades += 1
	
