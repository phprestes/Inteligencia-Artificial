:- begin_tests('05_mundo_fechado').

test('progenitor direto nao provado => false', [fail]) :-
    progenitor(pedro, maria).

test('negacao por falha tem sucesso quando a prova falha') :-
    \+ progenitor(pedro, maria).

test('negacao por falha falha quando a prova tem sucesso', [fail]) :-
    \+ progenitor(pedro, joao).

test('nao_progenitor/2 encapsula \\+') :-
    nao_progenitor(maria, pedro).

test('\\+ nao gera solucoes: joao TEM filhos', [fail]) :-
    \+ progenitor(joao, _).

test('gerar-e-testar: homens que nao sao filhos de joao',
     [set(P == [joao, pedro])]) :-
    homem(P),
    \+ progenitor(joao, P).

:- end_tests('05_mundo_fechado').
