extends Node2D

const TILE_COORDS: Array[Vector2i] = [
	Vector2i( 0,-2), Vector2i( 1,-2), Vector2i( 2,-2),
	Vector2i(-1,-1), Vector2i( 0,-1), Vector2i( 1,-1), Vector2i( 2,-1),
	Vector2i(-2, 0), Vector2i(-1, 0), Vector2i( 0, 0), Vector2i( 1, 0), Vector2i( 2, 0),
	Vector2i(-2, 1), Vector2i(-1, 1), Vector2i( 0, 1), Vector2i( 1, 1),
	Vector2i(-2, 2), Vector2i(-1, 2), Vector2i( 0, 2),
]

const RESOURCE_BAG: Array[HexTile.ResType] = [
	HexTile.ResType.WOOD, HexTile.ResType.WOOD, HexTile.ResType.WOOD, HexTile.ResType.WOOD,
	HexTile.ResType.BRICK, HexTile.ResType.BRICK, HexTile.ResType.BRICK,
	HexTile.ResType.SHEEP, HexTile.ResType.SHEEP, HexTile.ResType.SHEEP, HexTile.ResType.SHEEP,
	HexTile.ResType.WHEAT, HexTile.ResType.WHEAT, HexTile.ResType.WHEAT, HexTile.ResType.WHEAT,
	HexTile.ResType.ORE, HexTile.ResType.ORE, HexTile.ResType.ORE,
	HexTile.ResType.DESERT,
]

const NUMBER_BAG: Array[int] = [5, 2, 6, 3, 8, 10, 9, 12, 11, 4, 8, 10, 9, 4, 5, 6, 3, 11]

func _ready() -> void:
	position = get_viewport_rect().size / 2.0
	generate_board()

func generate_board() -> void:
	var resources := RESOURCE_BAG.duplicate()
	resources.shuffle()
	var numbers := NUMBER_BAG.duplicate()
	numbers.shuffle()

	var number_idx := 0
	for coord in TILE_COORDS:
		var tile := HexTile.new()
		tile.coord = coord
		tile.res_type = resources.pop_back()
		if tile.res_type != HexTile.ResType.DESERT:
			tile.number = numbers[number_idx]
			number_idx += 1
		tile.position = HexTile.axial_to_pixel(coord.x, coord.y)
		add_child(tile)
