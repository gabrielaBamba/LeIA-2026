% HECHOS: PADRES
padre(jose, juan).
padre(jose, ana).
padre(juan, pedro).
padre(juan, lucia).
padre(carlos, juana).
padre(carlos, mateo).
padre(pedro, tomas).

% HECHOS: MADRES
madre(marta, juan).
madre(marta, ana).
madre(rosa, pedro).
madre(rosa, lucia).
madre(ana, juana).
madre(ana, mateo).
madre(sofia, tomas).

% HECHOS: HOMBRE/MUJER
hombre(jose).
hombre(juan).
hombre(carlos).
hombre(pedro).
hombre(mateo).
hombre(tomas).

mujer(marta).
mujer(ana).
mujer(rosa).
mujer(lucia).
mujer(juana).
mujer(sofia).

% REGLAS
% Progenitor: padre o madre
progenitor(X, Y) :- padre(X, Y).
progenitor(X, Y) :- madre(X, Y).

% Antepasado (recursiva)
antepasado(X, Y) :- progenitor(X, Y).
antepasado(X, Y) :- progenitor(X, Z), antepasado(Z, Y).

% Hermano / hermana
hermano(X, Y) :-
    hombre(X),
    progenitor(Z, X),
    progenitor(Z, Y),
    dif(X, Y).

hermana(X, Y) :-
    mujer(X),
    progenitor(Z, X),
    progenitor(Z, Y),
    dif(X, Y).

% Abuelo / abuela
abuelo(X, Y) :-
    hombre(X),
    progenitor(X, Z),
    progenitor(Z, Y).

abuela(X, Y) :-
    mujer(X),
    progenitor(X, Z),
    progenitor(Z, Y).

% CONSULTAS
% Progenitores de pedro:
% ?- setof(X, progenitor(X, pedro), L).

% Antepasados de tomas:
% ?- setof(X, antepasado(X, tomas), L).

% Descendientes de jose:
% ?- setof(Y, antepasado(jose, Y), L).

% Hermanos y hermanas de lucia:
% ?- setof(X, hermano(X, lucia), L).
% ?- setof(X, hermana(X, mateo), L).

% Abuelos y abuelas de tomas:
% ?- setof(X, abuelo(X, tomas), L).
% ?- setof(X, abuela(X, tomas), L).

% Nietos de jose:
% ?- setof(Y, abuelo(jose, Y), L).

% Preguntas de si/no:
% ?- antepasado(jose, tomas).
% ?- hermano(juan, ana).
% ?- abuelo(jose, pedro).