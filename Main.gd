
extends Node3D

func _ready():
    var floor_body = StaticBody3D.new()
    add_child(floor_body)

    var mesh = MeshInstance3D.new()
    var box = BoxMesh.new()
    box.size = Vector3(12, 0.3, 12)
    mesh.mesh = box
    mesh.position.y = -0.15
    floor_body.add_child(mesh)

    var collision = CollisionShape3D.new()
    var shape = BoxShape3D.new()
    shape.size = box.size
    collision.shape = shape
    floor_body.add_child(collision)

    var camera = Camera3D.new()
    camera.position = Vector3(0, 5, 8)
    camera.look_at(Vector3.ZERO)
    add_child(camera)
    camera.current = true

    var light = DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-45, -35, 0)
    add_child(light)
