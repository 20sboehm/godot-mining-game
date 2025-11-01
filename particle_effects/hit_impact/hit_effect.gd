class_name HitEffect
extends Node3D

func _ready() -> void:
	$Hit.emitting = true
	$Sparks.emitting = true
	$DeathTimer.timeout.connect(_on_death)

func _on_death() -> void:
	queue_free()
