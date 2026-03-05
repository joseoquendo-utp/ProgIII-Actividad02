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
existen_conexiones_entre(X,Y) :-
    estan_conectados(X,Y,_).

/*2. Con que nodos esta conectado*/
cuales_conexiones_tiene(X,Nodo,Costo) :-
    estan_conectados(X,Nodo,Costo).

/*3. Tiene aristas*/
tiene_aristas(X) :-
    estan_conectados(X,_,_).

/*4. Costo de X a Z pasando por Y*/
cuanto_cuesta_entre(X,Y,Z,Total) :-
    estan_conectados(X,Y,C1),
    estan_conectados(Y,Z,C2),
    Total is C1 + C2.

/*5. Es posible viajar de X a Z*/
es_posible_viajar(X,Y) :-
    estan_conectados(X,Y,_).

es_posible_viajar(X,Y) :-
    estan_conectados(X,Z,_),
    es_posible_viajar(Z,Y).

/*6. Cuanto cuesta viajar desde X a Z*/
cuanto_cuesta_desde(X,Y,Costo) :-
    estan_conectados(X,Y,Costo).

cuanto_cuesta_desde(X,Y,Costo) :-
    estan_conectados(X,Z,C1),
    cuanto_cuesta_desde(Z,Y,C2),
    Costo is C1 + C2.
