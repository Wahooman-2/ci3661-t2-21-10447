% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre:
%  Carnet:
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).
prela(ci3661, ma1111).

% ------------------------------------------------- tus predicados


% prelacion_total(?A, ?B)
prelacion_total(A, B) :-
    prela(A, B).

prelacion_total(A, B) :-
    prela(A, C), prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
cadena(A, B, [A, B]) :-
    prela(A, B).

cadena(A, B, [A | Rest]) :-
    prela(A, C), cadena(C, B, Rest).

% no_miembro(+X, +Lista)
no_miembro(X, []).
no_miembro(X, [Head | Tail]) :-
    X \== Head, no_miembro(X, Tail).

% assits(+A, ?B, +Seen, ?Camino)
assist(A, B, Seen, [A, B]) :-
    no_miembro(A, Seen), prela(A, B), no_miembro(B, [A | Seen]).

assist(A, B, Seen, [A | Rest]) :-
    no_miembro(A, Seen), prela(A, C), assist(C, B, [A | Seen], Rest).

% cadena_segura(+A, ?B, ?Camino)
cadena_segura(A, B, Camino) :-
    assist(A, B, [], Camino).