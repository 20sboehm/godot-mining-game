class_name CopperRock
extends Rock

@onready var copper_ore: MeshInstance3D = $copper_rock/CopperRock/CopperOre
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D

func _ready() -> void:
	rock_type = RockType.COPPER
	
	initialize(rock_type)

func take_damage(dmg: int) -> void:
	if depleted:
		return
	
	hp -= dmg
	if hp <= 0:
		current_yield -= 1
		if current_yield == 0:
			depleted = true
			copper_ore.visible = false
		SignalB.rock_yield_collected.emit(rock_type)
		hp = rock_data[rock_type]["max_hp"]
