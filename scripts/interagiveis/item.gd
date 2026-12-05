extends Interagivel

@onready var textura = $Sprite2D #referencia a sprite do item
@export var tipo_item : DadosItens.Itens = DadosItens.Itens.MADEIRA #referencia um item novo do tipo do enum 
@export var quantidade = 1

const TEXTURAS = {  # carregar texturas
	DadosItens.Itens.DISCO: preload("res://assets/ui/disco.tres"),
	DadosItens.Itens.MADEIRA: preload("res://assets/ui/madeira.tres"),
	DadosItens.Itens.ESTACA: preload("res://assets/ui/estaca.tres"),
	DadosItens.Itens.ALHO: preload("res://assets/ui/alho.tres"),
	DadosItens.Itens.ENLATADO: preload("res://assets/ui/enlatado.tres")
}

func _ready() -> void:
	#atribui a textura certa ao item selecionado
	textura.texture = TEXTURAS[tipo_item]
	
func interagir():
	EstadoJogo.coletar(tipo_item, quantidade)
	queue_free()

func texto_principal():
	return "[E] Coletar"
	
