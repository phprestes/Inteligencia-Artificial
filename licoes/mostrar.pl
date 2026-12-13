% ============================================================================
% mostrar.pl  -  utilitario de exibicao das licoes
% ----------------------------------------------------------------------------
% Faz cada consulta "aparecer" no terminal do jeito que apareceria no console
% do SWI-Prolog: imprime o objetivo, e entao cada resposta (com o valor das
% variaveis) ou 'false.' quando nao ha prova. Assim da para ESTUDAR o
% comportamento de Prolog so rodando as demonstracoes.
% ============================================================================

:- ensure_loaded(library(aggregate)).

secao(Titulo) :-
    nl,
    format("~`=t~72|~n"),
    format("  ~w~n", [Titulo]),
    format("~`=t~72|~n").

nota(Texto) :-
    format("%% ~w~n", [Texto]).

% consulta/1: objetivo sem variaveis de interesse.
% Mostra 'true.' / 'false.' e, se houver, quantas provas o backtracking acha.
consulta(Objetivo) :-
    copy_term(Objetivo, Mostra),
    numbervars(Mostra, 0, _),
    format("~n?- ~q.~n", [Mostra]),
    (   \+ Objetivo
    ->  format("false.~n")
    ;   aggregate_all(count, Objetivo, N),
        (   N =:= 1
        ->  format("true.~n")
        ;   format("true.   (~w provas alternativas por backtracking)~n", [N])
        )
    ).

% consulta/2: Testemunha reune as variaveis cujo valor queremos ver.
% Mostra cada solucao encontrada por backtracking, na ordem em que Prolog acha.
consulta(Objetivo, Testemunha) :-
    copy_term(Objetivo-Testemunha, ObjM-TestM),
    numbervars(ObjM-TestM, 0, _),
    format("~n?- ~q.   % resposta em: ~q~n", [ObjM, TestM]),
    (   findall(Testemunha, Objetivo, Solucoes),
        Solucoes \== []
    ->  forall(member(S, Solucoes),
               ( copy_term(S, SM),
                 numbervars(SM, 0, _),
                 format("   ~q ;~n", [SM]) )),
        format("   false.   (fim do backtracking)~n")
    ;   format("false.~n")
    ).
