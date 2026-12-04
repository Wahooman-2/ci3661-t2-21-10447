% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Brian Orta
%  Carnet: 21-10447
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% Profesor es profesor de Estudiante sii Profesor dicta alguna materia que Estudiante cursa o cursó.
% profesor_de(?Profesor, ?Estudiante)
profesor_de(Profesor, Estudiante) :-
    dicta(Profesor, Materia), cursa(Estudiante, Materia).

% Estudiante aprueba Materia sii Estudiante cursa Materia y su nota es mayor o igual a 50.
% aprobado(?Estudiante, ?Materia)
aprobado(Estudiante, Materia) :-
    cursa(Estudiante, Materia), nota(Estudiante, Materia, Nota), Nota >= 50.

% Estudiante es aplazado sii existe alguna materia que cursó tal que su nota es menor que 50.
% aplazado(?Estudiante)
aplazado(Estudiante) :-
    nota(Estudiante, _, Nota), Nota < 50.

% Estudiante aprueba todas sii para todas las materias de Materias, Estudiante
% cursó la materia y su nota es mayor o igual a 50.
% aprobo_todas(?Estudiante, +Materias)
aprobo_todas(_, []).

aprobo_todas(Estudiante, [Primera | Resto]) :-
    aprobado(Estudiante, Primera), aprobo_todas(Estudiante, Resto).

% Estudiante puede inscribir Materia sii Estudiante aprobó todas las materias que son requisitos
% de Materia.
% puede_inscribir(?Estudiante, ?Materia)
puede_inscribir(Estudiante, Materia) :-
    requisitos(Materia, Req), aprobo_todas(Estudiante, Req).

% E1 y E2 son companeros sii E1 y E2 son distintos y cursan o cursaron alguna materia juntos.
% companeros(?E1, ?E2)
companeros(E1, E2) :-
    cursa(E1, Materia), cursa(E2, Materia), E1 \== E2.