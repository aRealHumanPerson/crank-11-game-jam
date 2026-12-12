extends Button

@onready var info_hover__machines_amount_: Label = $"../../../../../../Info hovers/info hover (Machines amount)"
@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var currentMachinePosX = -266
var currentMachinePosY = -50
var machineCost = 1100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(machineCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	info_hover__machines_amount_.text = "Buy machines to automatically turn cranks.
Your machines have turned " + str(int(Events.totalMachineGain)) + " cranks so far."
	amount.text = "Machines " + str(int(Events.machinesOwned)) + " -> " + str(int(Events.machinesOwned + 1))



func _on_pressed() -> void:
	if Events.score >= machineCost:
		Events.score -= machineCost
		Events.machinesOwned += 1
		machineCost = roundf(1100*1.15 ** Events.machinesOwned)
		cost.text = str(int(machineCost))
		Events.spawn_machine()
		
	else:
		print("Not enough money!")




func _on_mouse_entered() -> void:
	info_hover__machines_amount_.visible = true
	pass # Replace with function body.




func _on_mouse_exited() -> void:
	info_hover__machines_amount_.visible = false
