%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%union {
    double num;
}

%token <num> NUMERO
%type <num> expr

%left '+' '-'
%left '*' '/'
%right UMINUS

%%

programa:
    /* vazio */
    | programa linha
    ;

linha:
    '\n'
    | expr '\n'     { printf("%g\n", $1); }
    ;

expr:
    NUMERO                  { $$ = $1; }
    | expr '+' expr         { $$ = $1 + $3; }
    | expr '-' expr         { $$ = $1 - $3; }
    | expr '*' expr         { $$ = $1 * $3; }
    | expr '/' expr         {
        if ($3 == 0) {
            fprintf(stderr, "Erro: divisao por zero\n");
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
    }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')'          { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro de sintaxe: %s\n", s);
}