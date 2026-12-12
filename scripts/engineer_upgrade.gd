extends Button

@onready var info_hover__engineer_amount_: Label = $"../../../../../../Info hovers/info hover (Engineer amount)"
@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var engineerCost = 100


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	info_hover__engineer_amount_.text = "Hire engineers to turn cranks for you.
Your engineers have turned " + str(int(Events.totalEngineerGain)) + " cranks so far."
	cost.text = str(int(engineerCost))
	amount.text = "Engineers " + str(int(Events.engineersOwned)) + " -> " + str(int(Events.engineersOwned + 1))

	pass
	


func _on_pressed() -> void:
	if Events.score >= engineerCost:
		Events.score -= engineerCost
		Events.engineersOwned += 1
		engineerCost = roundf(100*1.15 ** Events.engineersOwned)
		cost.text = str(int(engineerCost))
		Events.spawn_engineer()
	else:
		print("Not enough money!")




func _on_mouse_entered() -> void:
		info_hover__engineer_amount_.visible = true
			



func _on_mouse_exited() -> void:
	info_hover__engineer_amount_.visible = false
