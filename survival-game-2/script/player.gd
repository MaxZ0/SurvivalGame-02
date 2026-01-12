extends CharacterBody2D

var speed := 100.0
var player_state := "idle"

@onready var anim := $AnimatedSprite2D


func _physics_process(_delta):
	var dir := Input.get_vector("left", "right", "up", "down")

	if dir == Vector2.ZERO:
		player_state = "idle"
	else:
		player_state = "walking"

	velocity = dir * speed
	move_and_slide()

	play_anim(dir)


func play_anim(dir: Vector2) -> void:
	if player_state == "idle":
		anim.play("idle")
		return

	# Diagonals FIRST
	if dir.x > 0.5 and dir.y < -0.5:
		anim.play("ne-walk")
	elif dir.x > 0.5 and dir.y > 0.5:
		anim.play("se-walk")
	elif dir.x < -0.5 and dir.y > 0.5:
		anim.play("sw-walk")
	elif dir.x < -0.5 and dir.y < -0.5:
		anim.play("nw-walk")

	# Cardinals
	elif dir.y < -0.5:
		anim.play("n-walk")
	elif dir.y > 0.5:
		anim.play("s-walk")
	elif dir.x > 0.5:
		anim.play("e-walk")
	elif dir.x < -0.5:
		anim.play("w-walk")

func player():
	pass
