extends Button

@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var currentholePosX = -266
var currentholePosY = 0
var holeCost = 20000000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(holeCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tooltip_text = "Harness the power of the cosmos to further your turning prowess.
Your black holes have turned " + str(int(Events.totalHoleGain)) + " cranks so far."
	amount.text = "Black holes " + str(int(Events.holesOwned)) + " -> " + str(int(Events.holesOwned + 1))



func _on_pressed() -> void:
	if Events.score >= holeCost:
		Events.score -=holeCost
		Events.holesOwned += 1
		holeCost = roundf(20000000*1.15 ** Events.holesOwned)
		cost.text = str(int(holeCost))
		if currentholePosX <= -566:
			currentholePosY += 30
			currentholePosX = -266
			
		Events.spawn_hole()
		currentholePosX -= 20
	else:
		print("Not enough money!")
