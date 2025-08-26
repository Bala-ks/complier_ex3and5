%{
#include "y.tab.h"
#include <stdlib.h>
%}

%%
[0-9]+"."[0-9]+   { yylval.fval = atof(yytext); return NUMBER; }
[0-9]+            { yylval.fval = atof(yytext); return NUMBER; }
[ \t]             ;   /* ignore spaces */
\n                return '\n';
"**"		  return POW;
.                 return yytext[0];
%%
int yywrap() { return 1; }

