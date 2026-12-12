extends Button

@onready var amount: Label = $"../Amount"
@onready var cost: Label = $"../Cost"
@onready var info_hover__turning_strength_: Label = $"../../../../../../Info hovers/info hover (Turning strength)"
@onready var turning_strength: TextureRect = $".."

var turnPower = 1
var powerIncreasePerUpgrade = 1
var Cost = 50
var level = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(Cost)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	info_hover__turning_strength_.text = "Invest in more efficient turning wrenches.
You have gained " + str(int(Events.totalClickGain)) + " cranks from clicking."
	cost.text = str(int(Cost))
	amount.text = "Turn power " + str(int(Events.clickPower + (Events.totalAutomaticCPSes * (Events.clickPercentOfAutoCranksPerSecond / 100)))) + " -> " + str(int(Events.clickPower + (Events.totalAutomaticCPSes * (Events.clickPercentOfAutoCranksPerSecond / 100)) + powerIncreasePerUpgrade))
	
	# Locked and unlocked image
	


func _on_pressed() -> void:
	if Events.score >= Cost:
		print("Clicked")
		level += 1
		Events.score -= Cost
		Events.clickPower += powerIncreasePerUpgrade
		
		Cost = int(int(Cost * 1.05 ** int(level)))
		cost.text = str(int(Cost))
		Events.clickUpgradesOwned += 1
	else:
		print("Not enough money.")
	pass # Replace with function body.




func _on_mouse_entered() -> void:
	info_hover__turning_strength_.visible = true
	
func _on_mouse_exited() -> void:
	info_hover__turning_strength_.visible = false
