extends Area2D
@export var _hit : int = 0
@export var Animator : AnimatedSprite2D
@export var is_Death : bool = false

@export var speed : float = -50

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	
	if is_Death == true:
		position += Vector2.ZERO
	else:
		position += Vector2(speed ,0) *_delta
		
	if position.x < -256:
		queue_free()
		
		
	pass


func _on_body_entered(_body: Node) -> void:
	
	if _body is CharacterBody2D and _body.isGameover == false:
		print("Player hit by slime!")
		_body.gameover()
	
	pass # Replace with function body.


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	if area.is_in_group("bullet"):
		_hit += 1
		print(_hit)
		if _hit >= 3 and is_Death == false:
			is_Death = true
			get_tree().current_scene.get_tree().current_scene.score += 1
			Animator.play("death")
			await get_tree().create_timer(1.0).timeout
			queue_free()
	pass # Replace with function body.
