% ============================================================================
% APOSTILA PRATICA DE PROLOG
% ============================================================================
% Prolog (Programming in Logic) e uma linguagem declarativa baseada em logica
% de predicados e clausulas de Horn. Um programa e uma colecao de clausulas
% (fatos e regras); o significado do programa e o conjunto de suas
% consequencias logicas.
%
% ESTUDE LENDO OS ARQUIVOS, NA ORDEM. Cada licao tem: um cabecalho que
% explica o conceito, o codigo que o realiza, e um predicado demo_N no fim
% que imprime consultas e respostas mostrando o comportamento de Prolog.
%
%   licoes/mostrar.pl               imprime consultas e respostas no terminal
%   licoes/01_termos.pl             termos: atomos, numeros, variaveis, estruturas
%   licoes/02_fatos.pl             fatos, functor, aridade, base de conhecimento
%   licoes/03_regras.pl            regras, conjuncao, disjuncao, composicao
%   licoes/04_unificacao.pl        =, \\=, ==, is; como Prolog casa termos
%   licoes/05_mundo_fechado.pl     mundo fechado (CWA) e negacao por falha (\\+)
%   licoes/06_corte_e_sld.pl       resolucao SLD, backtracking, corte (!)
%   licoes/07_listas_e_recursao.pl listas, caso base + passo, fecho transitivo
%
% COMO RODAR
%   make demo       ve o comportamento de Prolog, licao por licao (recomendado)
%   make test       roda a bateria de testes (plunit) e diz o que passou
%   make licao-3    roda so a demonstracao da licao 3
%   make check      verifica se tudo carrega sem erros
%   make repl       abre o console SWI com todos os predicados carregados
%
% Carregar este arquivo (swipl apostila.pl) deixa todos os predicados das
% licoes disponiveis para experimentar no console.
% ============================================================================

:- ensure_loaded('licoes/01_termos.pl').
:- ensure_loaded('licoes/02_fatos.pl').
:- ensure_loaded('licoes/03_regras.pl').
:- ensure_loaded('licoes/04_unificacao.pl').
:- ensure_loaded('licoes/05_mundo_fechado.pl').
:- ensure_loaded('licoes/06_corte_e_sld.pl').
:- ensure_loaded('licoes/07_listas_e_recursao.pl').

demo_tudo :-
    demo_1, demo_2, demo_3, demo_4, demo_5, demo_6, demo_7.
