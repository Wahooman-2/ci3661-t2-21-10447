% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Brian Orta
%  Carnet: 21-10447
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

% ------------------------------------------------- tus predicados

% A prela totalmente a B sii existe una cadena de prelaciones de A hasta B.
% prelacion_total(?A, ?B)
prelacion_total(A, B) :-
    prela(A, B).

prelacion_total(A, B) :-
    prela(A, C), prelacion_total(C, B).

% Camino es una lista de una cadena de materias donde cada una prela directamente a
% la siguiente, empezando por A y terminando en B.
% cadena(?A, ?B, ?Camino)
cadena(A, B, [A, B]) :-
    prela(A, B).

cadena(A, B, [A | Rest]) :-
    prela(A, C), cadena(C, B, Rest).

% X no es miembro de lista sii no pertenece a ella.
% no_miembro(+X, +Lista)
no_miembro(_, []).
no_miembro(X, [Head | Tail]) :-
    X \== Head, no_miembro(X, Tail).

% Seen contiene a una materia si esta es parte de la cadena de A hasta B y ya fue visitada.
% Camino contiene a todas las materias que hay que aprobar para inscribir B, empezando por A sin repetir.
% assist(+A, ?B, +Seen, ?Camino)
assist(A, B, Seen, [A, B]) :-
    no_miembro(A, Seen), prela(A, B), no_miembro(B, [A | Seen]).

assist(A, B, Seen, [A | Rest]) :-
    no_miembro(A, Seen), prela(A, C), assist(C, B, [A | Seen], Rest).

% Camino contiene a todas las materias que hay que aprobar para inscribir B, empezando por A sin repetirse.
% cadena_segura(+A, ?B, ?Camino)
cadena_segura(A, B, Camino) :-
    assist(A, B, [], Camino).