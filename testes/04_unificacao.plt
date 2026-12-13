:- begin_tests('04_unificacao').

test('variavel liga-se ao termo') :-
    X = pedro,
    X == pedro.

test('ligacao propaga dentro da estrutura') :-
    P = nome(_, silva),
    P = nome(joao, _),
    P == nome(joao, silva).

test('estruturas com functor diferente nao unificam', [fail]) :-
    data(1, 1, 2000) = hora(1, 1, 2000).

test('\\= confirma nao-unificacao') :-
    pedro \= joao.

test('= nao avalia aritmetica', [fail]) :-
    3 = 1 + 2.

test('is avalia aritmetica') :-
    R is 1 + 2,
    R == 3.

test('== nao liga variaveis', [fail]) :-
    _ == qualquer.

test('unificacao seleciona o fato certo: pai(pedro, F)') :-
    pai(pedro, F),
    F == joao.

:- end_tests('04_unificacao').
