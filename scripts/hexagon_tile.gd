extends Node2D
class_name HexTile

const SIZE := 60.0

enum ResType { WOOD, BRICK, SHEEP, WHEAT, ORE, DESERT }

const COLORS := {
	ResType.WOOD:   Color("#2d6a4f"),
	ResType.BRICK:  Color("#bc4749"),
	ResType.SHEEP:  Color("#90be6d"),
	ResType.WHEAT:  Color("#f4a261"),
	ResType.ORE:    Color("#6c757d"),
	ResType.DESERT: Color("#e9c46a"),
}

var coord: Vector2i = Vector2i.ZERO
var res_type: ResType = ResType.DESERT
var number: int = 0

func _ready() -> void:
	if number > 0:
		var label := Label.new()
		label.text = str(number)
		label.add_theme_font_size_override("font_size", 28)
		var color := Color.RED if number == 6 or number == 8 else Color.BLACK
		label.add_theme_color_override("font_color", color)
		label.size = Vector2(40, 40)
		label.position = Vector2(-20, -20)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		add_child(label)

func _draw() -> void:
	var points := PackedVector2Array()
	for i in range(6):
		var angle := PI / 6.0 + i * PI / 3.0
		points.append(Vector2(SIZE * cos(angle), SIZE * sin(angle)))
	draw_colored_polygon(points, COLORS[res_type])
	var outline := points.duplicate()
	outline.append(points[0])
	draw_polyline(outline, Color.BLACK, 2.0)

static func axial_to_pixel(q: int, r: int) -> Vector2:
	var x := SIZE * sqrt(3.0) * (q + r / 2.0)
	var y := SIZE * 1.5 * r
	return Vector2(x, y)
