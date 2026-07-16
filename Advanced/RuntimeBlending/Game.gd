extends Node3D

## Sample code on how to blend between variations during runtime/in-game.
##
## 1. Notice that BLENDING/TWEENING is VERY much experimental and there could be performance implications.
## 2. Instead of blending, you can switch to a new snapshot/variation directly, and it's much faster and more efficient (and it's production ready):
##	- runtime.set_active_snapshot("res://Variations/arch-greenish.tres")
##	- runtime.variation = 2 # variation index (same as the MeshInstance3D's VSRuntime node "Variation" property in the Inspector)

@export var runtime : VSRuntime
@export var blend_time := 1.5

func _ready():
	runtime.snapshot_blend_finished.connect(_on_snapshot_blend_finished)

	# Await a bit before starting the first blend...
	await get_tree().create_timer(0.25).timeout

	# This blends with the GPU using a custom blending shader
	# The shader can be either Lit or Unlit, check the VSRuntime node of the MeshInstance3D and choose Lit or Unlit in the Inspector.
	runtime.tween_to_snapshot("res://Variations/arch-bloodish.tres", blend_time)

	# If your model has a custom shader/material, then you have to blend with the CPU that does not use a custom shader,
	# but it's less efficient than blending with the GPU:
	# runtime.tween_to_snapshot_cpu("res://Variations/arch-bloodish.tres", blend_time)

	# Or switch to a new snapshot/variation directly (performant/fast):
	# runtime.set_active_snapshot("res://Variations/arch-greenish.tres")
	# runtime.variation = 2 # variation index

func _on_snapshot_blend_finished(to_path: String):
	runtime.tween_to_snapshot("res://Variations/arch-greenish.tres" if to_path == "res://Variations/arch-bloodish.tres" else "res://Variations/arch-bloodish.tres", blend_time)
