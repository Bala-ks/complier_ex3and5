%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
extern FILE *yyin;
int yylex();
%}

%union {
    double fval;
}

%token <fval> NUMBER
%type  <fval> expr

%left '+' '-'
%left '*' '/'
%left UMINUS
%right POW
%%

input:
    | input expr '\n'   { printf("The result is %g\n", $2); }
    ;

expr:
      NUMBER
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr POW expr    { int p = (int)$3; float res = 1; for (int i=0;i<p;i++) res *= $1; $$ = res; }
    | expr '/' expr     { 
                            if ($3 == 0) {
                                printf("Error: Division by zero\n"); 
                                $$ = 0; 
                            } else {
                                $$ = $1 / $3;
                            }
                         }
    | '(' expr ')'      { $$ = $2; }
    | '-' expr %prec UMINUS { $$ = -$2; }
    ;

%%


int main() {
    printf("Enter expression (CTRL+D to quit):\n");
    yyparse();
    return 0;
}

int yyerror(const char *s)
{
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}


