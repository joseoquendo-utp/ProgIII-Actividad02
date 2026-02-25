estan_conectados(vancouver, edmonton, 16).
estan_conectados(vancouver, calgary, 13).
estan_conectados(calgary, edmonton, 4).
estan_conectados(calgary, regina, 14).
estan_conectados(edmonton, saskatoon, 12).
estan_conectados(saskatoon, calgary, 9).
estan_conectados(saskatoon, winnipeg, 20).
estan_conectados(regina, saskatoon, 7).
estan_conectados(regina, winnipeg, 4).

cuanto_cuesta_de(X, Y, Costo) :- estan_conectados(X, Y, Costo).
existen_conexiones_entre(X, Y) :- estan_conectados(X, Y, _).
cuales_conexiones_tiene(X, Nodo) :- estan_conectados(X, Nodo, _).

tiene_aristas(X) :- estan_conectados(X, _, _).

cuanto_cuesta_entre(X, Y, Z, Total) :- 
    existen_conexiones_entre(X, Y),    
    existen_conexiones_entre(Y, Z),
    cuanto_cuesta_de(X, Y, Costo),
    cuanto_cuesta_de(Y, Z, Costo2),
    Total is Costo + Costo2.

es_posible_viajar(X, Z) :- 
    existen_conexiones_entre(X, _),    
    existen_conexiones_entre(_, Z).

/*
cuanto_cuesta_desde(X, Z, Total) :- 
    existen_conexiones_entre(X, _),    
    existen_conexiones_entre(_, Z),
	cuanto_cuesta_de(X, _, Costo),
    cuanto_cuesta_de(_, Z, Costo2),
    Total is Costo + Costo2.  
*/
    
