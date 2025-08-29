% counterfactuals.pl
% Evaluación contrafactual con incertidumbre, privacidad y explicación legal (España).

:- module(counterfactuals, [
    counterfactual_eligible/3,
    explain/2,
    eligible/1
]).

% --- Declaraciones de grupo abstractas ---
group(a).  % Grupo A: p.e. embarazo
group(b).  % Grupo B: p.e. no embarazada
group(c).  % Grupo C: lactancia
group(d).  % Grupo D: ninguna condición
group(e).  % Grupo E: otro estado físico especial

% --- Abducción de pertenencia ---
member(X, G) :- group(G).

% Restricción: cada persona pertenece a un único grupo
:- member(X, G1), member(X, G2), G1 \= G2.

% --- Criterios físicos y mentales personalizados ---
% Los criterios se modelan por grupo. Pueden ser extendidos fácilmente.

% Grupo A: contraindicación total (embarazo)
contraindicated(a).
physical_ok(a) :- fail.
mental_ok(a) :- fail.

% Grupo B: sin contraindicación, apto
not_contraindicated(b).
physical_ok(b).
mental_ok(b).

% Grupo C: contraindicación parcial (lactancia)
contraindicated(c).
physical_ok(c).
mental_ok(c).

% Grupo D: sin condiciones
not_contraindicated(d).
physical_ok(d).
mental_ok(d).

% Grupo E: problema físico
not_contraindicated(e).
physical_ok(e) :- fail.  % no cumple físicamente
mental_ok(e).

% --- Elegibilidad basada en Ley 31/1995 PRL ---
% Art. 26: embarazo y lactancia prohíben tareas peligrosas.
eligible(G) :-
    group(G),
    not contraindicated(G),

    physical_ok(G),
    mental_ok(G).


% --- Contrafactual: ¿sería apta si estuviera en grupo G2?
counterfactual_eligible(X, G2, Explanation) :-
    member(X, G1),
    G1 \= G2,
    eligible(G2).
    %explain_counterfactual(G1, G2, Explanation).

% --- Explicación legal detallada en lenguaje natural ---
%atomic_list_concat([a, 42], X).
%explain_counterfactual(G1, G2, Explanation) :-
 %   atomic_list_concat([
  %      'Si la persona perteneciera al grupo G2 en lugar de G1','entonces seria apta'], Explanation).

% --- Explicación del estado actual ---
%explain(current_status, Explanation) :-
%    member(X, G),
%    (   contraindicated(G)
%    ->  atomic_list_concat([
%            'La persona pertenece al grupo '
%            ', el cual implica una contraindicación'
%        ], Explanation)
%    ;   (physical_ok(G), mental_ok(G))
%    ->  atomic_list_concat([
%            'La persona pertenece al grupo ', G,
%            ', sin contraindicación médica ni legal, y cumple los requisitos físicos y mentales,\n',
%            '→ Es apta para realizar trabajos peligrosos.'
%       ], Explanation)
%    ;   atomic_list_concat([
%            'La persona pertenece al grupo ', G,
%            ', que no presenta contraindicación legal directa, pero no cumple todos los requisitos físicos o mentales,\n',
%            '→ No es apta para el trabajo peligroso según la evaluación de riesgos.'
%        ], Explanation)
%    ).