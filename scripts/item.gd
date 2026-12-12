extends Button

var item_effects: Array = []
var cost: int = 0

@onready var sprite = $TextureRect
@onready var item_name = $Label


func setup(tooltip: String, texture: Texture2D, effects: Array, upgrade_cost: int):
	text = ""
	tooltip_text = tooltip + " " + str(upgrade_cost) + " cranks."
	sprite.texture = texture
	item_effects = effects
	cost = upgrade_cost


func _on_pressed():
	# Check if the player has enough money
	if Events.score < cost:
		return

	# Remove the money
	Events.score -= cost

	# Apply upgrade effects
	for effect in item_effects:
		var target = effect["target"]
		var variable = effect["variable"]
		var operation = effect["operation"]
		var value = effect["value"]

		match operation:
			"+":
				target.set(variable, target.get(variable) + value)

			"-":
				target.set(variable, target.get(variable) - value)

			"*":
				target.set(variable, target.get(variable) * value)

			"/":
				if value != 0:
					target.set(variable, target.get(variable) / value)

	# Remove the purchased upgrade
	queue_free()
