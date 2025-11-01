extends Node


var player_inv: Inventory
var player_inv_open: bool = false

func _ready() -> void:
	# Create player inventory
	player_inv = Inventory.new(100)
	player_inv._inv[InvItem.Item.COPPER_ORE] = 6
