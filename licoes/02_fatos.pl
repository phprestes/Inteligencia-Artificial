% ============================================================================
% LICAO 2  -  FATOS: afirmacoes incondicionais
% ============================================================================
% Um FATO declara algo verdadeiro, sem condicoes. Termina com ponto.
%
%     progenitor(pedro, joao).     % "pedro e progenitor de joao"
%
% - 'progenitor' e o FUNCTOR (ou nome do predicado).
% - O numero de argumentos e a ARIDADE e faz parte da identidade:
%   homem/1 e homem/2 sao predicados DIFERENTES. Notacao: progenitor/2.
% - A ordem dos argumentos e uma CONVENCAO sua. Aqui:
%       progenitor(PaiOuMae, Filho).
%
% O conjunto de todos os fatos e regras e a BASE DE CONHECIMENTO. Uma
% consulta e provada procurando fatos (e regras) que casem com ela; com
% variaveis, Prolog percorre a base de cima para baixo e devolve cada
% casamento por backtracking.
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').

% Arvore genealogica usada nas licoes seguintes:
%
%         pedro
%           |
%         joao
%        /     \
%     maria    lucas
%
progenitor(pedro, joao).
progenitor(joao,  maria).
progenitor(joao,  lucas).

homem(pedro).
homem(joao).
homem(lucas).

mulher(maria).

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_2 -t halt licoes/02_fatos.pl
% ----------------------------------------------------------------------------
demo_2 :-
    secao("LICAO 2  -  FATOS"),

    nota("Consulta que casa com um fato: prova direta."),
    consulta(progenitor(pedro, joao)),

    nota("Com variavel no 2o argumento: Prolog enumera todos os filhos de joao."),
    consulta(progenitor(joao, Filho), Filho),

    nota("Variavel nas duas posicoes: todos os pares progenitor-filho da base."),
    consulta(progenitor(A, B), A-B),

    nota("Predicados diferem pela aridade; homem/1 e um predicado unario."),
    consulta(homem(X), X),
    consulta(mulher(Y), Y).
