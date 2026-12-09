%{
#include <stdlib.h>
#include "parser.tab.h"
%}

%option noyywrap nounput noinput

%%

[0-9]+(\.[0-9]+)?   { yylval.num = atof(yytext); return NUMERO; }
"+"                 { return '+'; }
"-"                 { return '-'; }
"*"                 { return '*'; }
"/"                 { return '/'; }
"("                 { return '('; }
")"                 { return ')'; }
\n                  { return '\n'; }
[ \t\r]+            { /* ignora espacos */ }
.                   { printf("Caractere invalido: %s\n", yytext); }

%%