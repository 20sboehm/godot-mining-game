extends Node3D

@export var hit_effect: PackedScene
@export var damage_number: PackedScene
@export var item_damage: Array = [4, 6]
var already_hit_objects: Array[Node3D] = []
var is_swinging: bool = false

@onready var anim: AnimationPlayer = $pickaxe/AnimationPlayer
@onready var shape_cast: ShapeCast3D = $ShapeCast3D

func _ready() -> void:
	anim.animation_finished.connect(_anim_finished)

func _process(_delta: float) -> void:
	if Input.is_action_pressed("use_item") and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if not is_swinging:
			is_swinging = true
			anim.play("Swing1")

func _physics_process(_delta: float) -> void:
	check_pickaxe_collision()

func check_pickaxe_collision() -> void:
	if shape_cast.enabled:
		if shape_cast.collision_result:
			for collision: Dictionary in shape_cast.collision_result:
				var point: Vector3 = collision["point"]
				var collider: Node3D = collision["collider"]
				if collider and collider.is_in_group("minable") and not collider in already_hit_objects:
					# Add to list so we don't hit the same enemy twice in one swing
					already_hit_objects.append(collider)
					
					# Determine damage
					var damage: int = randi_range(item_damage[0], item_damage[1])
					#if anim.current_animation == "Swing3":
						#damage *= 1.5
					
					# Spawn hit effect
					var effect: Node3D = hit_effect.instantiate()
					effect.position = point
					get_tree().root.get_child(0).add_child(effect)
					
					# Spawn damage number
					var dmg_num: DamageNumber = damage_number.instantiate()
					dmg_num.position = point
					dmg_num.text = str(damage)
					get_tree().root.get_child(0).add_child(dmg_num)
					
					# Apply damage to object
					collider.take_damage(damage)
					
					#sword_hit.play()
					#AudioManager.create_3d_audio_at_location(point, SoundEffect.SOUND_EFFECT_TYPE.SWORD_HIT)
					
					# Disable shape cast and end for loop
					#shape_cast.set_deferred("enabled", false)
					break

# Called by animation player
func enable_shapecast() -> void:
	shape_cast.force_shapecast_update()
	shape_cast.set_deferred("enabled", true)
	
	#AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.SWORD_WHOOSH)

# Called by animation player
func disable_shapecast() -> void:
	shape_cast.set_deferred("enabled", false)
	
	already_hit_objects = []

func _anim_finished(_anim_name: String) -> void:
	is_swinging = false
