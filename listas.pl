% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Brian Orta
%  Carnet: 21-10447
% =====================================================================
:- encoding(utf8).

% Comprimida contiene en orden de aparición la cantidad de veces que
% aparece consecutivamente cada elemento de Lista.
% comprimir(+Lista, ?Comprimida)
comprimir([], []).
comprimir([X], [X-1]).

comprimir([X, X | Resto], [X-N | Demas]) :-
    comprimir([X | Resto], [X-M | Demas]), N is M + 1.

comprimir([X, Y | Resto], [X-1 | Demas]) :-
    X \== Y, comprimir([Y | Resto], Demas).

% Lista contiene una instancia de cada elemento de Comprimida de manera consecutiva por
% la cantidad de veces que aparece en Comprimida, en orden de aparición.
% expandir(+Comprimida, ?Lista)
expandir([], []).

expandir([X-1 | Resto], [X | Demas]) :-
    expandir(Resto, Demas).

expandir([X-N | Resto], [X | Demas]) :-
    N > 1, M is N - 1, expandir([X-M | Resto], Demas).