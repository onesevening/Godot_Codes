extends Node

@export var slime_sense : PackedScene
@export var spawn_timer : Timer
@export var score : int
@export var score_label : Label
@export var gameover_label : Label


func _ready() -> void:
#initial
	gameover_label.visible = false
	score = 0
	pass
	
func _process(delta: float) -> void:
	
	if spawn_timer.wait_time >=1:
		spawn_timer.wait_time -= 1 *delta / 60
		
	score_label.text = "Score:" + str(score)	
	pass


func _spawn_smile() -> void:
	var slime_node: Node = slime_sense.instantiate()
	slime_node.position = Vector2(260,randf_range(50,100))
	
	get_tree().current_scene.add_child(slime_node)
	print("slime spawned")
	pass # Replace with function body.

func _show_gameover() -> void:
	gameover_label.visible = true
	pass
