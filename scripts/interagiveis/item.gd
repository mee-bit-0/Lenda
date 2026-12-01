extends Interagivel

@export var itens = EstadoJogo.Itens 
@export var quantidade = 1

var TEXTURAS = {
	itens.DISCO: preload("res://assets/ui/disco.tres"),
	itens.MADEIRA: preload("res://assets/ui/madeira.tres"),
	itens.ESTACA: preload("res://assets/ui/madeira.tres"),
	itens.ALHO: preload("res://assets/ui/alho.tres"),
	itens.ENLATADO: preload("res://assets/ui/enlatado.tres")
}

func selecionar_item(item: String):
	var item_select = item 
	get_node("Sprite2D").texture = TEXTURAS[item]

func sortear_item() -> void:
	var chave_select = TEXTURAS.keys().pick_random()
	selecionar_item(chave_select)

func posicionar_item(coordenadas: Vector2, item: String) -> void:
	var instancia_item = Item.instantiate()
	instancia_item.position = coordenadas
	instancia_item.selecionar_item(item)
	add_child(instancia_item)
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	
	pass # Replace with function body.
