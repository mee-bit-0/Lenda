extends Node

#=======================INVENTARIO==========================
signal inventario_alterado

var inventario = { 
	DadosItens.Itens.MADEIRA: 0, 
	DadosItens.Itens.ESTACA: 0, 
	DadosItens.Itens.DISCO: 0, 
	DadosItens.Itens.ALHO: 0, 
	DadosItens.Itens.ENLATADO: 0 }

func coletar(item, qtd):
	if qtd > 0:
		inventario[item] += qtd
		inventario_alterado.emit()
	
func utilizar(item, qtd):
	if inventario[item] > 0 && inventario[item] >=qtd:  #ve se tem o item e se é suficiente
		inventario[item] -= qtd
		inventario_alterado.emit()
		return true
	else:
		return false
		
func quantidade(item):
	return inventario[item]
#=========================================================
