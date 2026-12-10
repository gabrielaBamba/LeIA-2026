% HECHOS: 

% Skills
posee_skill(maria, gestion_rrhh).
posee_skill(maria, buena_comunicacion).
posee_skill(maria, uml).
posee_skill(maria, java).
posee_skill(juan, python).
posee_skill(juan, javascript).
posee_skill(juan, buena_comunicacion).
posee_skill(lucia, empatia_con_clientes).
posee_skill(lucia, uml).

% Roles preferidos
prefiere_rol(maria, lider).
prefiere_rol(maria, disenador).
prefiere_rol(juan, programador).
prefiere_rol(juan, analista).
prefiere_rol(lucia, analista).

% Lugares a los que puede trasladarse
se_puede_trasladar(maria, cordoba).
se_puede_trasladar(maria, exterior).
se_puede_trasladar(juan, capital).
se_puede_trasladar(juan, mendoza).
se_puede_trasladar(lucia, cordoba).

% RELACION ENTRE HABILIDADES Y ROLES

es_para(gestion_rrhh, lider).
es_para(buena_comunicacion, lider).

es_para(buena_comunicacion, analista).
es_para(empatia_con_clientes, analista).
es_para(uml, analista).

es_para(uml, disenador).
es_para(arquitecturas, disenador).

es_para(java, programador).
es_para(javascript, programador).
es_para(php, programador).
es_para(cpp, programador).
es_para(python, programador).

% REGLAS

es_apto(Persona, Rol) :-
    prefiere_rol(Persona, Rol),
    posee_skill(Persona, Skill),
    es_para(Skill, Rol).

empleado_disponible(Persona, Rol, Ubicacion) :-
    se_puede_trasladar(Persona, Ubicacion),
    es_apto(Persona, Rol).

disponible_para_rol(Persona, Rol) :-
    es_apto(Persona, Rol).

