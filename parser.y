%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "tabela.h"

int yylex(void);
void yyerror(const char *s);
%}

%union {
    double num;
    char *str;
}

%token <num> NUMERO
%token <str> IDENT STRING
%token SQRT POW PRINT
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
    | expr '\n'             { printf("%g\n", $1); }
    | atribuicao '\n'
    | comando_print '\n'
    ;

atribuicao:
    IDENT '=' expr {
        definir_variavel($1, $3);
        free($1);
    }
    ;

comando_print:
    PRINT lista_args        { printf("\n"); }
    ;

lista_args:
    arg_print
    | lista_args ','        { printf(" "); } arg_print
    ;

arg_print:
    STRING                  { printf("%s", $1); free($1); }
    | expr                  { printf("%g", $1); }
    ;

expr:
    NUMERO                  { $$ = $1; }
    | IDENT                 { $$ = obter_variavel($1); free($1); }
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
    | SQRT '(' expr ')'     {
        // evita raiz de numero negativo
        if ($3 < 0) {
            fprintf(stderr, "Erro: raiz quadrada de numero negativo\n");
            $$ = 0;
        } else {
            $$ = sqrt($3);
        }
    }
    | POW '(' expr ',' expr ')' { $$ = pow($3, $5); }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro de sintaxe: %s\n", s);
}