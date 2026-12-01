extends Node

#=======================INVENTARIO==========================
signal inventario_alterado

enum Itens { MADEIRA, ESTACA, DISCO, ALHO, ENLATADO }
var inventario = { 
	Itens.MADEIRA: 0, 
	Itens.ESTACA: 0, 
	Itens.DISCO: 0, 
	Itens.ALHO: 0, 
	Itens.ENLATADO: 0 }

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
