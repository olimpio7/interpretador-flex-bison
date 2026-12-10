#include <stdio.h>

extern int yyparse(void);
extern FILE *yyin;

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            fprintf(stderr, "Erro: nao foi possivel abrir o arquivo '%s'\n", argv[1]);
            return 1;
        }
    }

    int resultado = yyparse();

    if (argc > 1) {
        fclose(yyin);
    }

    return resultado;
}