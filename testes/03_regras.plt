:- begin_tests('03_regras').

test('pai/2: conjuncao progenitor + homem') :-
    pai(pedro, joao).

test('mae/2 falha para joao (nao e mulher)', [fail]) :-
    mae(joao, _).

test('ninguem cadastrado e mae de maria', [fail]) :-
    mae(_, maria).

test('avo/2: pedro e avo de maria e de lucas', [set(N == [lucas, maria])]) :-
    avo(pedro, N).

test('filho_ou_filha/2: disjuncao por clausulas', [set(X == [lucas, maria])]) :-
    filho_ou_filha(X, joao).

test('as duas formas de disjuncao dao o mesmo resultado') :-
    findall(X, filho_ou_filha(X, joao),    A), sort(A, As),
    findall(X, filho_ou_filha_v2(X, joao), B), sort(B, Bs),
    As == Bs.

test('irmao/2: lucas e irmao de maria', [nondet]) :-
    irmao(lucas, maria).

:- end_tests('03_regras').
