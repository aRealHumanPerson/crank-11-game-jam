extends Button

@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"


var templeCost = 130000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(templeCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tooltip_text = "Pray to the dial gods for assistance.
You have gained " + str(int(Events.totalTempleGain)) + " cranks from the gods."
	amount.text = "Temples " + str(int(Events.templesOwned)) + " -> " + str(int(Events.templesOwned + 1))



func _on_pressed() -> void:
	if Events.score >= templeCost:
		Events.score -=templeCost
		Events.templesOwned += 1
		templeCost = roundf(130000*1.15 ** Events.templesOwned)
		cost.text = str(int(templeCost))
			
		Events.spawn_temple()

	else:
		print("Not enough money!")
