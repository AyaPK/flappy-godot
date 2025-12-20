extends TextureRect

var scroll := 0.0
@export var speed := 0.2
var scrolling := true

func _process(delta):
	if scrolling:
		scroll += speed * delta
		var mat = self.material as ShaderMaterial
		mat.set_shader_parameter("scroll", scroll)
