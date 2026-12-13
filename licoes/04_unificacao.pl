% ============================================================================
% LICAO 4  -  UNIFICACAO: como Prolog "casa" dois termos
% ============================================================================
% Unificar T1 e T2 = achar uma substituicao de variaveis que torne os dois
% termos identicos. E o unico mecanismo de passagem de dados em Prolog.
%
% Regras da unificacao:
%   1. atomo/numero unifica apenas com um igual a si mesmo.
%   2. uma variavel unifica com qualquer termo (e fica LIGADA a ele).
%   3. duas estruturas unificam se: mesmo functor, mesma aridade e os
%      argumentos correspondentes unificam (recursivamente).
%
% Operadores relacionados:
%   =    tenta unificar (pode ligar variaveis)
%   \=   verdade se os termos NAO unificam
%   ==   igualdade ESTRUTURAL; nao liga nada (so vale se ja forem iguais)
%   is   avalia aritmetica:  X is 1+2  liga X = 3     ( =  NAO calcula! )
%
% Unificacao nao avalia: 1+2 e a estrutura +(1,2), diferente do numero 3.
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').
:- ensure_loaded('03_regras.pl').

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_4 -t halt licoes/04_unificacao.pl
% ----------------------------------------------------------------------------
demo_4 :-
    secao("LICAO 4  -  UNIFICACAO"),

    nota("Variavel liga-se a um atomo."),
    consulta(X = pedro, X),

    nota("A ligacao propaga por dentro das estruturas."),
    consulta((P = nome(_, silva), P = nome(joao, _)), P),

    nota("Estruturas casam functor a functor, argumento a argumento."),
    consulta(data(D, maio, A) = data(15, maio, 1960), D-A),

    nota("Falha de unificacao: functores diferentes (data vs hora)."),
    consulta(data(1, 1, 2000) = hora(1, 1, 2000)),

    nota("\\= confirma que dois termos NAO unificam."),
    consulta(pedro \= joao),

    nota("'=' nao calcula: 3 e 1+2 nao unificam (arvore +(1,2) != numero 3)."),
    consulta(3 = 1 + 2),
    nota("'is' calcula:"),
    consulta(R is 1 + 2, R),

    nota("'==' nao liga variaveis; '=' liga."),
    consulta(V == qualquer, V),
    consulta(Y = qualquer, Y),

    nota("Unificacao em acao numa consulta real: que fato casa este molde?"),
    consulta(pai(pedro, F), F).
