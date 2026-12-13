:- begin_tests('06_corte_e_sld').

test('sem corte: todas as solucoes por backtracking', [set(F == [lucas, maria])]) :-
    progenitores(joao, F).

test('com corte: apenas a primeira solucao', [set(P == [pedro])]) :-
    primeiro_progenitor(P, _).

test('corte impede a segunda resposta mesmo com backtracking',
     [set(F == [maria])]) :-
    primeiro_progenitor(joao, F).

test('rotulo/2 como if-then-else: joao e homem', [nondet]) :-
    rotulo(joao, homem).

test('rotulo/2: maria cai no ramo senao', [nondet]) :-
    rotulo(maria, 'nao-homem').

test('maximo/3 com A maior') :-
    maximo(7, 3, 7).

test('maximo/3 com B maior') :-
    maximo(2, 9, 9).

test('maximo/3: cut evita uma segunda resposta errada', [set(M == [7])]) :-
    maximo(7, 3, M).

:- end_tests('06_corte_e_sld').
