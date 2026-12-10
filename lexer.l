%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}

%option noyywrap nounput noinput yylineno

%%

"sqrt"                      { return SQRT; }
"pow"                       { return POW; }
"print"                     { return PRINT; }
"if"                        { return IF; }

\"[^\"\n]*\"                {
    // copia o texto sem as aspas
    int len = yyleng - 2;
    yylval.str = malloc(len + 1);
    memcpy(yylval.str, yytext + 1, len);
    yylval.str[len] = '\0';
    return STRING;
}

[0-9]+(\.[0-9]+)?           { yylval.num = atof(yytext); return NUMERO; }
[a-zA-Z_][a-zA-Z0-9_]*      { yylval.str = strdup(yytext); return IDENT; }

">="                        { return MAIOR_IGUAL; }
"<="                        { return MENOR_IGUAL; }
"=="                        { return IGUAL; }
"!="                        { return DIFERENTE; }
">"                         { return '>'; }
"<"                         { return '<'; }
"="                         { return '='; }
"+"                         { return '+'; }
"-"                         { return '-'; }
"*"                         { return '*'; }
"/"                         { return '/'; }
"("                         { return '('; }
")"                         { return ')'; }
","                         { return ','; }

\n                          { return '\n'; }
[ \t\r]+                    { /* ignora espacos */ }
.                           { fprintf(stderr, "Erro lexico (linha %d): caractere invalido '%s'\n", yylineno, yytext); }

%%