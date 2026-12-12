extends Button

@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var currenttornadoPosX = -266
var currenttornadoPosY = 0
var tornadoCost = 1400000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(tornadoCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tooltip_text = "Harness the power of natural disasters to turn cranks quicker.
Your tornadoes have spun " + str(int(Events.totalTornadoGain)) + " cranks so far."
	amount.text = "Tornadoes " + str(int(Events.tornadoesOwned)) + " -> " + str(int(Events.tornadoesOwned + 1))



func _on_pressed() -> void:
	if Events.score >= tornadoCost:
		Events.score -=tornadoCost
		Events.tornadoesOwned += 1
		tornadoCost = roundf(1400000*1.15 ** Events.tornadoesOwned)
		cost.text = str(int(tornadoCost))
		if currenttornadoPosX <= -566:
			currenttornadoPosY += 30
			currenttornadoPosX = -266
			
		Events.spawn_tornado()
		currenttornadoPosX -= 20
	else:
		print("Not enough money!")
