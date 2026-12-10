% HECHOS
% Lo que hace Sebastian
hace(sebastian, ayudar).
hace(sebastian, mentir).

% Clasificacion de las acciones
accion_buena(ayudar).
accion_mala(mentir).

% REGLAS
% Si alguien hace algo bueno, es bueno
bueno(X) :- hace(X, A), accion_buena(A).

% Si alguien hace algo malo, es malo
malo(X) :- hace(X, A), accion_mala(A).

% CONSULTAS
% Es posible deducir que Sebastian es bueno?
% ?- bueno(sebastian).

% Es posible deducir que Sebastian es malo?
% ?- malo(sebastian).