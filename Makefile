SWIPL ?= swipl

.PHONY: all demo test check repl clean help

all: demo test

# Demonstra o comportamento de Prolog, licao por licao (consultas + respostas).
demo:
	@$(SWIPL) -q -g demo_tudo -t halt apostila.pl

# Bateria de testes (plunit): imprime cada verificacao e o que passou/falhou.
test:
	@$(SWIPL) -q -g "consult('testes/rodar.pl'), (run_tests -> halt(0) ; halt(1))"

# Roda so uma licao:  make licao-1 ... make licao-7
licao-%:
	@$(SWIPL) -q -g demo_$* -t halt apostila.pl

# So verifica se tudo carrega sem erros nem warnings.
check:
	@$(SWIPL) -q -g "halt(0)" -t "halt(1)" apostila.pl

# Console SWI com todos os predicados das licoes carregados.
repl:
	@$(SWIPL) apostila.pl

clean:
	@echo "nada a limpar"

help:
	@echo "make demo      - comportamento de Prolog, licao por licao (recomendado)"
	@echo "make test      - roda a bateria de testes (plunit)"
	@echo "make licao-3   - roda so a demonstracao da licao 3"
	@echo "make check     - verifica se tudo carrega sem erros"
	@echo "make repl      - abre o console SWI com tudo carregado"
