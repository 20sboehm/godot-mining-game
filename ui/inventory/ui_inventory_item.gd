class_name UIInventoryItem
extends PanelContainer

const UI_INVENTORY_ITEM = preload("uid://bb4b5eh3sda82")

var _icon: Texture2D
var _item_label: String
var _amount: String

static func create(item: InvItem.Item, val: int) -> UIInventoryItem:
	var inv_item: UIInventoryItem = UI_INVENTORY_ITEM.instantiate()
	
	inv_item._icon = load(InvItem.item_data[item]["icon_uid"])
	inv_item._item_label = InvItem.item_data[item]["item_label"]
	inv_item._amount = "x" + str(val)
	
	return inv_item

func _ready() -> void:
	%Icon.texture = _icon
	%ItemLabel.text = _item_label
	%Amount.text = _amount

#func set_item(item: InvItem.Item) -> void:
	#icon.texture = load(InvItem.item_data[item]["icon_uid"])
#
#func set_count(val: int) -> void:
	#if val == 0:
		#push_error("You should not be displaying items with a count of '0'")
	#
	#amount.text = "x" + str(val)
