%{
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}

%option noyywrap nounput noinput

%%

"sqrt"                      { return SQRT; }
"pow"                       { return POW; }

[0-9]+(\.[0-9]+)?           { yylval.num = atof(yytext); return NUMERO; }
[a-zA-Z_][a-zA-Z0-9_]*      { yylval.str = strdup(yytext); return IDENT; }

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
.                           { printf("Caractere invalido: %s\n", yytext); }

%%