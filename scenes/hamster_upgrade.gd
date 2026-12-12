extends Button

@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var hamsterCost = 12000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(hamsterCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tooltip_text = "Trap hamsters in wheels to turn cranks for you.
Your hamsters have turned " + str(int(Events.totalHamsterGain)) + " cranks so far."
	amount.text = "Hamsters " + str(int(Events.hamstersOwned)) + " -> " + str(int(Events.hamstersOwned + 1))



func _on_pressed() -> void:
	if Events.score >= hamsterCost:
		Events.score -=hamsterCost
		Events.hamstersOwned += 1
		hamsterCost = roundf(12000*1.15 ** Events.hamstersOwned)
		cost.text = str(int(hamsterCost))

		Events.spawn_hamster()
	else:
		print("Not enough money!")
