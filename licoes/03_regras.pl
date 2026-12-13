% ============================================================================
% LICAO 3  -  REGRAS: verdades condicionais
% ============================================================================
% Uma REGRA tem a forma:
%
%     Cabeca :- Corpo.      leia-se:  "Cabeca e verdade SE Corpo e verdade"
%
% CONJUNCAO (E): virgula entre objetivos no corpo.
%     pai(P, F) :- progenitor(P, F), homem(P).
%     "P e pai de F se P e progenitor de F E P e homem"
%
% DISJUNCAO (OU): duas formas equivalentes
%     (a) varias clausulas com a mesma cabeca
%           filho_ou_filha(X, P) :- pai(P, X).
%           filho_ou_filha(X, P) :- mae(P, X).
%     (b) o operador ';' dentro de um corpo
%           filho_ou_filha(X, P) :- ( pai(P, X) ; mae(P, X) ).
%
% COMPOSICAO: regras usam outras regras. avo/2 usa pai/2, que usa
% progenitor/2. Voce constroi vocabulario novo a partir do antigo.
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').
:- ensure_loaded('02_fatos.pl').        % reaproveita progenitor/2, homem/1, mulher/1

% conjuncao: as duas condicoes precisam valer
pai(P, F) :-
    progenitor(P, F),
    homem(P).

mae(M, F) :-
    progenitor(M, F),
    mulher(M).

% conjuncao encadeada: pai de alguem que e progenitor de N
avo(A, N) :-
    pai(A, X),
    progenitor(X, N).

% disjuncao por multiplas clausulas
filho_ou_filha(X, P) :- pai(P, X).
filho_ou_filha(X, P) :- mae(P, X).

% mesma relacao escrita com ';' (so para comparar as duas formas)
filho_ou_filha_v2(X, P) :- ( pai(P, X) ; mae(P, X) ).

% reuso + desigualdade estrutural (\==) para nao casar alguem consigo mesmo
irmao(A, B) :-
    homem(A),
    progenitor(P, A),
    progenitor(P, B),
    A \== B.

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_3 -t halt licoes/03_regras.pl
% ----------------------------------------------------------------------------
demo_3 :-
    secao("LICAO 3  -  REGRAS"),

    nota("pai/2 combina duas condicoes com virgula (conjuncao)."),
    consulta(pai(pedro, joao)),
    consulta(pai(joao, Filho), Filho),

    nota("mae/2: joao falha na condicao mulher/1, logo nao e mae de ninguem."),
    consulta(mae(joao, _)),
    consulta(mae(M, maria), M),

    nota("avo/2: regra que chama outra regra, que chama fatos."),
    consulta(avo(pedro, Neto), Neto),

    nota("filho_ou_filha/2: disjuncao por duas clausulas."),
    consulta(filho_ou_filha(Quem, joao), Quem),

    nota("irmao/2: reuso de progenitor/2 + \\== ; lucas e irmao de quem?"),
    consulta(irmao(lucas, De), De).
