:- begin_tests('07_listas_e_recursao').

test('pertence/2: elemento presente', [nondet]) :-
    pertence(b, [a, b, c]).

test('pertence/2: elemento ausente', [fail]) :-
    pertence(z, [a, b, c]).

test('pertence/2 gera todos os elementos', [set(X == [a, b, c])]) :-
    pertence(X, [a, b, c]).

test('comprimento/2 conta os elementos') :-
    comprimento([a, b, c, d], 4).

test('concatena/3 junta duas listas') :-
    concatena([1, 2], [3, 4], [1, 2, 3, 4]).

test('concatena/3 de tras pra frente: divisoes de [1,2,3]',
     [set(P-S == [ [] - [1, 2, 3],
                   [1] - [2, 3],
                   [1, 2] - [3],
                   [1, 2, 3] - [] ])]) :-
    concatena(P, S, [1, 2, 3]).

test('soma_lista/2 soma os numeros') :-
    soma_lista([10, 20, 30], 60).

test('inverte/2 com acumulador') :-
    inverte([a, b, c], [c, b, a]).

test('ancestral/2: descendentes de pedro', [set(D == [joao, lucas, maria])]) :-
    ancestral(pedro, D).

test('ancestral/2: ancestrais de maria', [set(A == [joao, pedro])]) :-
    ancestral(A, maria).

:- end_tests('07_listas_e_recursao').
