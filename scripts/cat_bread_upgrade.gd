extends Button

@onready var cost: Label = $"../Cost"
@onready var amount: Label = $"../Amount"

var cat_breadCost = 330000000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost.text = str(int(cat_breadCost))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	tooltip_text = "Uses the ancient knowledge that a cat lands on it's feet and
buttered toast lands on the butter side to create a 
turning paradox that produces infinite energy.
The magicality of the cats even bolsters your click power.
Your cat paradoxes have turned " + str(int(Events.totalCat_BreadGain)) + " cranks so far."
	amount.text = "Cats and bread " + str(int(Events.cat_breadOwned)) + " -> " + str(int(Events.cat_breadOwned + 1))



func _on_pressed() -> void:
	if Events.score >= cat_breadCost:
		Events.score -=cat_breadCost
		Events.cat_breadOwned += 1
		cat_breadCost = roundf(330000000*1.15 ** Events.cat_breadOwned)
		cost.text = str(int(cat_breadCost))
			
		Events.spawn_cat_bread()
	else:
		print("Not enough money!")
