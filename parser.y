%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "tabela.h"

int yylex(void);
void yyerror(const char *s);
extern int yylineno;

// controla se o comando atual deve ser executado (usado pelo if)
int executar = 1;
%}

%union {
    double num;
    int cond;
    char *str;
}

%token <num> NUMERO
%token <str> IDENT STRING
%token SQRT POW PRINT IF
%token MAIOR_IGUAL MENOR_IGUAL IGUAL DIFERENTE

%type <num> expr
%type <cond> condicao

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
    | comando_if
    ;

comando_if:
    IF condicao { executar = $2; } '\n' instrucao_if { executar = 1; }
    ;

instrucao_if:
    atribuicao '\n'
    | comando_print '\n'
    ;

condicao:
    expr '>' expr           { $$ = ($1 > $3); }
    | expr '<' expr         { $$ = ($1 < $3); }
    | expr MAIOR_IGUAL expr { $$ = ($1 >= $3); }
    | expr MENOR_IGUAL expr { $$ = ($1 <= $3); }
    | expr IGUAL expr       { $$ = ($1 == $3); }
    | expr DIFERENTE expr   { $$ = ($1 != $3); }
    ;

atribuicao:
    IDENT '=' expr {
        if (executar) {
            definir_variavel($1, $3);
        }
        free($1);
    }
    ;

comando_print:
    PRINT lista_args        { if (executar) printf("\n"); }
    ;

lista_args:
    arg_print
    | lista_args ','        { if (executar) printf(" "); } arg_print
    ;

arg_print:
    STRING                  { if (executar) printf("%s", $1); free($1); }
    | expr                  { if (executar) printf("%g", $1); }
    ;

expr:
    NUMERO                  { $$ = $1; }
    | IDENT                 {
        if (executar) {
            $$ = obter_variavel($1);
        } else {
            $$ = 0;
        }
        free($1);
    }
    | expr '+' expr         { $$ = $1 + $3; }
    | expr '-' expr         { $$ = $1 - $3; }
    | expr '*' expr         { $$ = $1 * $3; }
    | expr '/' expr         {
        if (!executar) {
            $$ = 0;
        } else if ($3 == 0) {
            fprintf(stderr, "Erro (linha %d): divisao por zero\n", yylineno);
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
    }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')'          { $$ = $2; }
    | SQRT '(' expr ')'     {
        // evita raiz de numero negativo
        if (!executar) {
            $$ = 0;
        } else if ($3 < 0) {
            fprintf(stderr, "Erro (linha %d): raiz quadrada de numero negativo\n", yylineno);
            $$ = 0;
        } else {
            $$ = sqrt($3);
        }
    }
    | POW '(' expr ',' expr ')' { $$ = executar ? pow($3, $5) : 0; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro de sintaxe (linha %d): %s\n", yylineno, s);
}