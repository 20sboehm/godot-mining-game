class_name Player
extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const SENSITIVITY_FACTOR = 1000
var mouse_sens: float = 2.0

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D

func _ready() -> void:
	SignalB.rock_yield_collected.connect(_rock_yield_collected)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sens / SENSITIVITY_FACTOR)
		head.rotate_x(-event.relative.y * mouse_sens / SENSITIVITY_FACTOR)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-80.0), deg_to_rad(80.0))

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _rock_yield_collected(rock_type: Rock.RockType) -> void:
	var rock_data: Dictionary = Rock.rock_data[rock_type]
	var yield_type: InvItem.Item = rock_data["yield_item"]
	var yield_amount: int = rock_data["yield_amount"]
	
	InvManager.player_inv.add_item(yield_type, yield_amount)
	
	print("tin: " + str(InvManager.player_inv._inv[InvItem.Item.TIN_ORE]))
	print("copper: " + str(InvManager.player_inv._inv[InvItem.Item.COPPER_ORE]))
