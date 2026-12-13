% ============================================================================
% LICAO 5  -  SUPOSICAO DO MUNDO FECHADO (Closed World Assumption)
% ============================================================================
% Prolog assume que a base de conhecimento contem TUDO que e verdade.
% Consequencia:
%     conseguiu provar          -> true
%     nao conseguiu provar      -> false
% Nao existe "nao sei". Ausencia de prova e tratada como falsidade.
%
% NEGACAO POR FALHA:   \+ Objetivo
%     verdade se Prolog NAO consegue provar Objetivo.
%     Nao e a negacao logica classica; e "falha em provar".
%
% Cuidado: \+ com variavel livre nao GERA solucoes, so testa.
%     \+ progenitor(joao, _)  pergunta "joao nao e progenitor de NINGUEM?"
%     e ja falha no primeiro _ que casa.
% O padrao correto e GERAR candidatos e depois NEGAR:  gera(X), \+ exclui(X).
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').
:- ensure_loaded('03_regras.pl').

% "nao e progenitor" definido explicitamente por negacao por falha
nao_progenitor(A, B) :-
    \+ progenitor(A, B).

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_5 -t halt licoes/05_mundo_fechado.pl
% ----------------------------------------------------------------------------
demo_5 :-
    secao("LICAO 5  -  MUNDO FECHADO"),

    nota("pedro->joao->maria: pedro NAO e progenitor DIRETO de maria."),
    nota("Nao ha fato nem regra que prove isso, entao a resposta e false."),
    consulta(progenitor(pedro, maria)),

    nota("Negacao por falha: verdadeira justamente porque a prova falhou."),
    consulta(\+ progenitor(pedro, maria)),

    nota("E falsa quando a prova tem sucesso."),
    consulta(\+ progenitor(pedro, joao)),

    nota("nao_progenitor/2 apenas encapsula esse \\+ ."),
    consulta(nao_progenitor(maria, pedro)),

    nota("Perigo: \\+ nao liga variaveis. Isto pergunta 'joao nao tem filho?'"),
    consulta(\+ progenitor(joao, _)),

    nota("Padrao gerar-e-testar: homens que NAO sao filhos de joao."),
    consulta((homem(P), \+ progenitor(joao, P)), P).
