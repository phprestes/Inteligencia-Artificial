:- begin_tests('02_fatos').

test('fato provado diretamente') :-
    progenitor(pedro, joao).

test('joao tem dois filhos', [set(F == [lucas, maria])]) :-
    progenitor(joao, F).

test('tres pares progenitor-filho no total') :-
    findall(_, progenitor(_, _), L),
    length(L, 3).

test('homens cadastrados', [set(H == [joao, lucas, pedro])]) :-
    homem(H).

test('unica mulher cadastrada', [set(M == [maria])]) :-
    mulher(M).

:- end_tests('02_fatos').
