extends KinematicBody

export var mouse_sensitivity = 0.05
export var move_speed = 5.0

onready var gimbal = $Gimbal
onready var camera = $Gimbal/Camera

var velocity = Vector3()

func _ready():
    Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
    if event is InputEventMouseMotion:
        gimbal.rotate_y(deg2rad(-event.relative.x * mouse_sensitivity))
        camera.rotate_x(deg2rad(-event.relative.y * mouse_sensitivity))
        camera.rotation.x = clamp(camera.rotation.x, deg2rad(-90), deg2rad(90))

func _physics_process(delta):
    velocity = Vector3()

    var direction = Vector3()
    if Input.is_action_pressed("move_forward"):
        direction -= gimbal.global_transform.basis.z
    if Input.is_action_pressed("move_backward"):
        direction += gimbal.global_transform.basis.z
    if Input.is_action_pressed("move_left"):
        direction -= gimbal.global_transform.basis.x
    if Input.is_action_pressed("move_right"):
        direction += gimbal.global_transform.basis.x

    velocity = direction.normalized() * move_speed

    move_and_slide(velocity, Vector3.UP)
