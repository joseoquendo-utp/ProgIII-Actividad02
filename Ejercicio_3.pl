estan_conectados(vancouver, edmonton, 16).
estan_conectados(vancouver, calgary, 13).
estan_conectados(calgary, edmonton, 4).
estan_conectados(calgary, regina, 14).
estan_conectados(edmonton, saskatoon, 12).
estan_conectados(saskatoon, calgary, 9).
estan_conectados(saskatoon, winnipeg, 20).
estan_conectados(regina, saskatoon, 7).
estan_conectados(regina, winnipeg, 4).

/*1. Existe conexion*/
existen_conexiones_entre(X, Y) :- estan_conectados(X, Y, _).

/*2. Con que nodos estan conectados*/
cuanto_cuesta_de(X, Nodo, Costo) :- estan_conectados(X, Nodo, Costo).
cuales_conexiones_tiene(X, Nodo, Costo) :- estan_conectados(X, Nodo, Costo).

/*3. Tiene aristas*/
tiene_aristas(X) :- estan_conectados(X, _, _).

/*4. Costo desde nodo X a Z pasando por Y*/
cuanto_cuesta_entre(X, Y, Z, Total) :-
    existen_conexiones_entre(X, Y),    
    existen_conexiones_entre(Y, Z),
    cuanto_cuesta_de(X, Y, Costo),
    cuanto_cuesta_de(Y, Z, Costo2),
    Total is Costo + Costo2.


/*5. Es posible viajar*/
es_posible_viajar(X, Y) :- existen_conexiones_entre(X, Y).


/*6. es posible desde X a Z*/
es_posible_viajar(X, Y) :- 
    existen_conexiones_entre(X, Z), 
    es_posible_viajar(Z, Y).  

/*7. Cuanto cuesta de X a Z*/
cuanto_cuesta_desde(X, Y, Costo) :- 
    existen_conexiones_entre(X, Y, Costo).
cuanto_cuesta_desde(X, Y, Costo) :- 
    existen_conexiones_entre(X, Z, C1), 
    es_posible_viajar(Z, Y, C2), 
	Costo is C1 + C2.