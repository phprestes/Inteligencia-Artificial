:- begin_tests('01_termos').

test('ha 4 pessoas cadastradas') :-
    findall(x, pessoa(_, _, _), L),
    length(L, 4).

test('estrutura aninhada casa por posicao', [nondet]) :-
    pessoa(nome(pedro, silva), masculino, data(15, maio, 1960)).

test('functor/3 devolve nome e aridade da estrutura') :-
    functor(data(15, maio, 1960), data, 3).

test('arg/3 acessa argumento pela posicao') :-
    arg(2, data(15, maio, 1960), maio).

test('nao-tipado: variavel casa com numero, atomo e estrutura',
     [set(X == [42, pedro, data(1, 1, 2000)])]) :-
    member(X, [42, pedro, data(1, 1, 2000)]).

:- end_tests('01_termos').
