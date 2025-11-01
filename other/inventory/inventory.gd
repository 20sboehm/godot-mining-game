class_name Inventory
extends Resource

var _inv: Dictionary[InvItem.Item, int]

func _init(_inv_size: int) -> void:
	for item: int in InvItem.Item.values():
		_inv[item] = 0

func get_inv_data() -> Dictionary[InvItem.Item, int]:
	return _inv

func add_item(item_type: InvItem.Item, count: int) -> void:
	_inv[item_type] += count
	
	SignalB.inventory_updated.emit()

func remove_item(item_type: InvItem.Item, count: int) -> void:
	if _inv[item_type] - count < 0:
		push_error("Cannot remove more items than you have")
	_inv[item_type] -= count
	
	SignalB.inventory_updated.emit()

func has_item(item_type: InvItem.Item, count: int) -> bool:
	return _inv[item_type] >= count
