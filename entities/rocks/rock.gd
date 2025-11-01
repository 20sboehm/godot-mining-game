class_name Rock
extends StaticBody3D

var rock_type: RockType
var hp: int
var depleted: bool = false
var current_yield: int

enum RockType {
	TIN,
	COPPER
}

const rock_data: Dictionary[RockType, Dictionary] = {
	RockType.TIN: {
		"max_hp": 20,
		"max_yield": 5,
		"yield_item": InvItem.Item.TIN_ORE,
		"yield_amount": 1
	},
	RockType.COPPER: {
		"max_hp": 30,
		"max_yield": 5,
		"yield_item": InvItem.Item.COPPER_ORE,
		"yield_amount": 1
	},
}

## Set base values like health and current yield
func initialize(_rock_type: RockType) -> void:
	hp = rock_data[_rock_type]["max_hp"]
	current_yield = rock_data[_rock_type]["max_yield"]
