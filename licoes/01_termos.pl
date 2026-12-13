% ============================================================================
% LICAO 1  -  TERMOS: os dados de Prolog
% ============================================================================
% Tudo em Prolog e um TERMO. Nao ha distincao entre "dado" e "codigo".
%
%   Termos simples
%     atomo     -> comeca com minuscula, ou vem entre aspas simples
%                  ex:  pedro    'Rua das Flores'    []    +
%     numero    -> inteiro ou real           ex:  42    -7    3.14
%     variavel  -> comeca com maiuscula ou _ ex:  X   Pessoa   _   _resto
%                  uma variavel e um "espaco em branco" a ser preenchido
%
%   Termos compostos (ESTRUTURAS) = functor + argumentos; formam ARVORES
%     data(15, maio, 1960)
%     nome(pedro, silva)
%     pessoa(nome(pedro, silva), masculino, data(15, maio, 1960))
%                 \___ estrutura dentro de estrutura ___/
%
%   Listas sao acucar sintatico para a estrutura '[|]'/2:
%     [a, b, c]  ==  '[|]'(a, '[|]'(b, '[|]'(c, [])))
%
% Prolog NAO e tipado: o mesmo argumento aceita atomo, numero ou estrutura
% sem reclamar. O significado vem so do uso nas regras.
% ----------------------------------------------------------------------------

:- ensure_loaded('mostrar.pl').

% Fatos com estrutura aninhada e numeros:
% pessoa(nome(Primeiro, Sobrenome), Genero, data(Dia, Mes, Ano)).
pessoa(nome(pedro, silva), masculino, data(15, maio,      1960)).
pessoa(nome(joao,  silva), masculino, data(20, junho,     1985)).
pessoa(nome(maria, silva), feminino,  data(10, outubro,   2010)).
pessoa(nome(lucas, silva), masculino, data(5,  fevereiro, 2012)).

% ----------------------------------------------------------------------------
% Demonstracao:  swipl -q -g demo_1 -t halt licoes/01_termos.pl
% ----------------------------------------------------------------------------
demo_1 :-
    secao("LICAO 1  -  TERMOS"),

    nota("Um fato inteiro e apenas um termo composto guardado na base."),
    consulta(pessoa(nome(pedro, silva), masculino, data(15, maio, 1960))),

    nota("Variaveis casam com qualquer termo: primeiro nome + ano de cada pessoa."),
    consulta(pessoa(nome(P, _), _, data(_, _, Ano)), P-Ano),

    nota("Decompor uma estrutura: functor/3 devolve nome e aridade."),
    consulta(functor(data(15, maio, 1960), F, A), F/A),

    nota("Acessar um argumento pela posicao: arg/3."),
    consulta(arg(2, data(15, maio, 1960), Mes), Mes),

    nota("Nao-tipado: a mesma variavel casa com numero, atomo ou estrutura."),
    consulta(member(X, [42, pedro, data(1, 1, 2000)]), X),

    nota("Lista e estrutura: separar cabeca e cauda por unificacao."),
    consulta([Primeiro | Resto] = [a, b, c], Primeiro-Resto).
