% ============================================================================
% LICAO 7  -  LISTAS E RECURSAO
% ============================================================================
% Lista = []  (vazia)   ou   [Cabeca | Cauda]   onde Cauda tambem e lista.
%     [a, b, c]  =  [a | [b, c]]  =  [a | [b | [c | []]]]
%
% Quase toda relacao sobre listas segue o mesmo esqueleto recursivo:
%     CASO BASE : resposta para a lista vazia (ou de um elemento)
%     PASSO     : liga a resposta de [C|Cauda] a resposta de Cauda
%
% Recursao tambem percorre a base de conhecimento: ancestral/2 e o
% FECHO TRANSITIVO de progenitor/2 (progenitor, ou progenitor de ancestral).
%
% Muitos destes predicados sao RELACIONAIS: funcionam "de tras pra frente".
% concatena/3, por exemplo, tanto junta listas quanto enumera as divisoes
% possiveis de uma lista.
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').
:- ensure_loaded('02_fatos.pl').

% pertence/2  (equivale ao member/2 nativo)
pertence(X, [X | _]).                 % caso base: esta na cabeca
pertence(X, [_ | Cauda]) :-           % passo: procura na cauda
    pertence(X, Cauda).

% comprimento/2
comprimento([], 0).                            % caso base
comprimento([_ | Cauda], N) :-                 % passo: conta na volta
    comprimento(Cauda, N0),
    N is N0 + 1.

% concatena/3  (equivale ao append/3 nativo)
concatena([], Lista, Lista).                          % caso base
concatena([C | Cauda], Lista, [C | Resto]) :-         % passo
    concatena(Cauda, Lista, Resto).

% soma_lista/2
soma_lista([], 0).
soma_lista([C | Cauda], S) :-
    soma_lista(Cauda, S0),
    S is S0 + C.

% inverte/2  (com acumulador: eficiente, tail-recursivo)
inverte(Lista, Invertida) :-
    inverte(Lista, [], Invertida).
inverte([], Acc, Acc).
inverte([C | Cauda], Acc, R) :-
    inverte(Cauda, [C | Acc], R).

% ancestral/2  =  fecho transitivo de progenitor/2
ancestral(A, D) :-                    % caso base: progenitor direto
    progenitor(A, D).
ancestral(A, D) :-                    % passo: progenitor de um ancestral de D
    progenitor(A, X),
    ancestral(X, D).

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_7 -t halt licoes/07_listas_e_recursao.pl
% ----------------------------------------------------------------------------
demo_7 :-
    secao("LICAO 7  -  LISTAS E RECURSAO"),

    nota("pertence/2: caso base (esta na cabeca) OU passo (procura na cauda)."),
    consulta(pertence(b, [a, b, c])),
    nota("Com variavel, o MESMO predicado gera os elementos um a um."),
    consulta(pertence(X, [a, b, c]), X),

    nota("comprimento/2: conta na volta da recursao (N is N0 + 1)."),
    consulta(comprimento([a, b, c, d], N), N),

    nota("concatena/3 junta duas listas..."),
    consulta(concatena([1, 2], [3, 4], T), T),
    nota("...e, de tras pra frente, enumera as divisoes de [1,2,3]."),
    consulta(concatena(Pre, Suf, [1, 2, 3]), Pre-Suf),

    nota("soma_lista/2 e inverte/2: mesmo esqueleto base + passo."),
    consulta(soma_lista([10, 20, 30], S), S),
    consulta(inverte([a, b, c], R), R),

    nota("ancestral/2: recursao sobre a base. Descendentes de pedro:"),
    consulta(ancestral(pedro, D), D),
    nota("...e subindo a cadeia: ancestrais de maria."),
    consulta(ancestral(A, maria), A).
