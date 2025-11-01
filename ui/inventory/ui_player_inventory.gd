extends PanelContainer


var inventory_slots: Array[UIInventoryItem]

@onready var item_list: VBoxContainer = $MarginContainer/VBoxContainer/ItemList

func _ready() -> void:
	SignalB.inventory_updated.connect(_inventory_updated)
	
	draw_inventory()

func _process(_delta: float) -> void:
	visible = InvManager.player_inv_open

func draw_inventory() -> void:
	for child in item_list.get_children():
		child.queue_free()
	
	var inv_data: Dictionary[InvItem.Item, int] = InvManager.player_inv.get_inv_data()
	for item: InvItem.Item in inv_data.keys():
		if inv_data[item] > 0:
			var ui_item: UIInventoryItem = UIInventoryItem.create(item, inv_data[item])
			item_list.add_child(ui_item)
			inventory_slots.append(ui_item)

func _inventory_updated() -> void:
	draw_inventory()
