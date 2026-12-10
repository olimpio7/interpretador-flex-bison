#include <stdio.h>

/* Funcao gerada pelo Bison para iniciar a analise sintatica */
extern int yyparse(void);

int main(void) {
    /* Executa o parser lendo da entrada padrao (stdin) */
    return yyparse();
}