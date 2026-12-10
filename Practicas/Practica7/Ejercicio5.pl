% BASE DE CONOCIMIENTO: VACUNAS

vacuna(comirnaty_jn1).
vacuna(sinopharm).

% Comirnaty JN.1
edad_minima(comirnaty_jn1, 12).

contraindicacion(comirnaty_jn1, anafilaxia).
contraindicacion(comirnaty_jn1, reaccion_alergica_grave).
contraindicacion(comirnaty_jn1, alergia_dosis_previa_arnm).
contraindicacion(comirnaty_jn1, alergia_componentes).
contraindicacion(comirnaty_jn1, alergia_polietilenglicol).

% Sinopharm
edad_minima(sinopharm, 3).

contraindicacion(sinopharm, hipersensibilidad).
contraindicacion(sinopharm, reaccion_alergica_grave).
contraindicacion(sinopharm, enfermedades_cronicas).
contraindicacion(sinopharm, trombocitopenia).
contraindicacion(sinopharm, trastornos_coagulacion).
contraindicacion(sinopharm, epilepsia).


% BASE DE HECHOS: PERSONAS
% persona(Nombre, Edad, Comorbilidades).

persona(juan, 25, []).
persona(maria, 10, []).
persona(pedro, 2, []).
persona(ana, 40, [anafilaxia]).
persona(luis, 60, [enfermedades_cronicas]).
persona(sofia, 15, [alergia_polietilenglicol]).
persona(carlos, 35, [trombocitopenia]).
persona(laura, 28, [miocarditis]).
persona(diego, 50, [epilepsia, enfermedad_aguda_grave]).
persona(lucia, 5, [hipersensibilidad]).


% REGLAS

% Verifica si la persona cumple con la edad minima.
cumple_edad(Persona, Vacuna) :-
    persona(Persona, Edad, _),
    edad_minima(Vacuna, Minima),
    Edad >= Minima.

% Verifica si la persona tiene alguna contraindicacion
% para una vacuna.
tiene_contraindicacion(Persona, Vacuna) :-
    persona(Persona, _, Comorbilidades),
    member(Condicion, Comorbilidades),
    contraindicacion(Vacuna, Condicion).

% Determina si una vacuna puede aplicarse a una persona.
puede_vacunarse(Persona, Vacuna) :-
    persona(Persona, _, _),
    vacuna(Vacuna),
    cumple_edad(Persona, Vacuna),
    \+ tiene_contraindicacion(Persona, Vacuna).

% Obtiene la lista de vacunas que puede recibir una persona.
vacunas_para(Persona, Lista) :-
    persona(Persona, _, _),
    findall(Vacuna, puede_vacunarse(Persona, Vacuna), Lista).

listado_general(Lista) :-
    findall(Persona-Vacunas,
            vacunas_para(Persona, Vacunas),
            Lista).

% CONSULTAS

% Vacunas que puede recibir una persona:
% ?- vacunas_para(juan, Lista).

% Personas que pueden recibir Sinopharm:
% ?- findall(Persona, puede_vacunarse(Persona, sinopharm), Lista).

% Personas que pueden recibir Comirnaty:
% ?- findall(Persona, puede_vacunarse(Persona, comirnaty_jn1), Lista).

% Listado general de personas y vacunas que pueden recibir:
% ?- listado_general(Lista).
