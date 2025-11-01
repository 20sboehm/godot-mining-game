class_name InvItem
extends Resource

enum Item {
	TIN_ORE,
	COPPER_ORE,
}

const item_data: Dictionary[Item, Dictionary] = {
	Item.TIN_ORE: {
		"item_label": "Tin Ore",
		"icon_uid": "uid://ilaqq68x08xj",
		"value": 10,
	},
	Item.COPPER_ORE: {
		"item_label": "Copper Ore",
		"icon_uid": "uid://b5rtit6pfvgf4",
		"value": 20,
	},
}

var item_type: Item
var count: int

func _init(_item_type: Item, _count: int) -> void:
	item_type = _item_type
	count = _count
