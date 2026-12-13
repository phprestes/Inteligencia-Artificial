% Carrega todas as licoes e todos os arquivos de teste, para 'make test'.
:- use_module(library(plunit)).

:- ensure_loaded('../licoes/01_termos.pl').
:- ensure_loaded('../licoes/02_fatos.pl').
:- ensure_loaded('../licoes/03_regras.pl').
:- ensure_loaded('../licoes/04_unificacao.pl').
:- ensure_loaded('../licoes/05_mundo_fechado.pl').
:- ensure_loaded('../licoes/06_corte_e_sld.pl').
:- ensure_loaded('../licoes/07_listas_e_recursao.pl').

:- consult('01_termos.plt').
:- consult('02_fatos.plt').
:- consult('03_regras.plt').
:- consult('04_unificacao.plt').
:- consult('05_mundo_fechado.plt').
:- consult('06_corte_e_sld.plt').
:- consult('07_listas_e_recursao.plt').
