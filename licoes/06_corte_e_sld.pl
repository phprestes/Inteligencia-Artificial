% ============================================================================
% LICAO 6  -  RESOLUCAO SLD, BACKTRACKING E CORTE (!)
% ============================================================================
% Como Prolog procura uma prova (resolucao SLD):
%   - clausulas testadas de CIMA para BAIXO (ordem no arquivo)
%   - objetivos do corpo resolvidos da ESQUERDA para a DIREITA
%   - BACKTRACKING: ao falhar (ou ao pedir mais respostas), volta ao ultimo
%     ponto de escolha e tenta a alternativa seguinte
%
% CORTE  !  : objetivo que tem sucesso uma vez e, ao ser atravessado,
% DESCARTA os pontos de escolha criados desde a entrada na clausula atual
% (inclusive a escolha de qual clausula usar). Serve para:
%   - "a primeira solucao ja basta"
%   - podar ramos que voce sabe que nao levam a nada (desempenho)
%   - montar if-then-else:   ( Cond -> Entao ; Senao )
%
% Cut "verde": nao muda as respostas, so corta trabalho.
% Cut "vermelho": muda o conjunto de respostas (ver maximo/3 abaixo).
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').
:- ensure_loaded('02_fatos.pl').

% SEM corte: o backtracking entrega todas as solucoes
progenitores(P, F) :-
    progenitor(P, F). 

% COM corte: para na primeira solucao encontrada
primeiro_progenitor(P, F) :-
    progenitor(P, F),
    !.

% cut montando if-then-else: se e homem, para na 1a clausula; senao, cai na 2a
rotulo(Pessoa, homem)  :- homem(Pessoa), !.
rotulo(_,      'nao-homem').

% maximo/3 com cut VERMELHO: sem o '!' a 2a clausula daria uma resposta errada
maximo(A, B, A) :- A >= B, !.
maximo(_, B, B).

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_6 -t halt licoes/06_corte_e_sld.pl
% ----------------------------------------------------------------------------
demo_6 :-
    secao("LICAO 6  -  SLD, BACKTRACKING E CORTE"),

    nota("Sem corte: backtracking entrega TODAS as solucoes, na ordem do arquivo."),
    consulta(progenitores(joao, F), F),

    nota("Com corte: '!' congela a busca apos a 1a solucao."),
    consulta(primeiro_progenitor(P, _), P),

    nota("Mesmo pedindo mais respostas, nao ha 2a: o corte fechou os pontos de escolha."),
    consulta(primeiro_progenitor(joao, F), F),

    nota("rotulo/2 como if-then-else: joao casa a 1a clausula e para."),
    consulta(rotulo(joao, R), R),
    consulta(rotulo(maria, R), R),

    nota("maximo/3: o cut impede a 2a clausula de produzir uma resposta errada."),
    consulta(maximo(7, 3, M), M),
    consulta(maximo(2, 9, M), M).
