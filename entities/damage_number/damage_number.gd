class_name DamageNumber
extends Label3D

const SPEED = 1.0

func _ready() -> void:
	$LifetimeTimer.timeout.connect(die)

func _process(delta: float) -> void:
	position.y += SPEED * delta

func die() -> void:
	queue_free()
