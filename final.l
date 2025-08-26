%{
#include <stdio.h>
#include <stdlib.h>

%}



DIGIT           [0-9]
LETTER          [a-zA-Z_]
ID              {LETTER}({LETTER}|{DIGIT})*
INT_LITERAL     {DIGIT}+
FLOAT_LITERAL   {DIGIT}+(\.{DIGIT}+)?([eE][+-]?{DIGIT}+)?[fFdD]?
STRING_LITERAL  \"([^\"\\]|\\.)*\"
CHAR_LITERAL    \'([^\'\\]|\\.)\'

%%

"//".*                      { printf("COMMENT(SINGLE_LINE)\n"); }


"if"                        { printf("KEYWORD(if)\n"); }
"else"                      { printf("KEYWORD(else)\n"); }
"for"                       { printf("KEYWORD(for)\n"); }
"while"                     { printf("KEYWORD(while)\n"); }
"do"                        { printf("KEYWORD(do)\n"); }
"switch"                    { printf("KEYWORD(switch)\n"); }
"case"                      { printf("KEYWORD(case)\n"); }
"break"                     { printf("KEYWORD(break)\n"); }
"continue"                  { printf("KEYWORD(continue)\n"); }
"return"                    { printf("KEYWORD(return)\n"); }
"class"                     { printf("KEYWORD(class)\n"); }
"interface"                 { printf("KEYWORD(interface)\n"); }
"enum"                      { printf("KEYWORD(enum)\n"); }
"extends"                   { printf("KEYWORD(extends)\n"); }
"implements"                { printf("KEYWORD(implements)\n"); }
"public"                    { printf("KEYWORD(public)\n"); }
"private"                   { printf("KEYWORD(private)\n"); }
"protected"                 { printf("KEYWORD(protected)\n"); }
"static"                    { printf("KEYWORD(static)\n"); }
"final"                     { printf("KEYWORD(final)\n"); }
"abstract"                  { printf("KEYWORD(abstract)\n"); }
"synchronized"              { printf("KEYWORD(synchronized)\n"); }
"volatile"                  { printf("KEYWORD(volatile)\n"); }
"native"                    { printf("KEYWORD(native)\n"); }
"strictfp"                  { printf("KEYWORD(strictfp)\n"); }
"try"                       { printf("KEYWORD(try)\n"); }
"catch"                     { printf("KEYWORD(catch)\n"); }
"finally"                   { printf("KEYWORD(finally)\n"); }
"throw"                     { printf("KEYWORD(throw)\n"); }
"throws"                    { printf("KEYWORD(throws)\n"); }
"package"                   { printf("KEYWORD(package)\n"); }
"import"                    { printf("KEYWORD(import)\n"); }
"int"                       { printf("KEYWORD(int)\n"); }
"float"                     { printf("KEYWORD(float)\n"); }
"double"                    { printf("KEYWORD(double)\n"); }
"char"                      { printf("KEYWORD(char)\n"); }
"boolean"                   { printf("KEYWORD(boolean)\n"); }
"void"                      { printf("KEYWORD(void)\n"); }
"long"                      { printf("KEYWORD(long)\n"); }
"short"                     { printf("KEYWORD(short)\n"); }
"byte"                      { printf("KEYWORD(byte)\n"); }
"super"                     { printf("KEYWORD(super)\n"); }
"this"                      { printf("KEYWORD(this)\n"); }
"new"                       { printf("KEYWORD(new)\n"); }
"instanceof"                { printf("KEYWORD(instanceof)\n"); }
"true"                      { printf("BOOLEAN_LITERAL(true)\n"); }
"false"                     { printf("BOOLEAN_LITERAL(false)\n"); }
"null"                      { printf("NULL_LITERAL\n"); }


"++"{ID}                   { printf("UNARY_PRE_INCREMENT(%s)\n", yytext); }
"--"{ID}                    { printf("UNARY_PRE_DECREMENT(%s)\n", yytext); }
{ID}"++"                    { printf("UNARY_POST_INCREMENT(%s)\n", yytext); }
{ID}"--"                    { printf("UNARY_POST_DECREMENT(%s)\n", yytext); }
"!"{ID}                     { printf("UNARY_LOGICAL_NOT(%s)\n", yytext); }
"~"{ID}                     { printf("UNARY_BITWISE_NOT(%s)\n", yytext); }
"+"{ID}                     { printf("UNARY_PLUS(%s)\n", yytext); }
"-"{ID}                     { printf("UNARY_MINUS(%s)\n", yytext); }

"++"                        { printf("INCREMENT_OPERATOR\n"); }
"--"                        { printf("DECREMENT_OPERATOR\n"); }
"!"                         { printf("LOGICAL_NOT_OPERATOR\n"); }
"~"                         { printf("BITWISE_NOT_OPERATOR\n"); }

"+"                         { printf("PLUS_OPERATOR\n"); }
"-"                         { printf("MINUS_OPERATOR\n"); }
"*"                         { printf("MULTIPLY_OPERATOR\n"); }
"/"                         { printf("DIVIDE_OPERATOR\n"); }
"%"                         { printf("MODULUS_OPERATOR\n"); }

"="                         { printf("ASSIGNMENT_OPERATOR\n"); }
"+="                        { printf("ADD_ASSIGN_OPERATOR\n"); }
"-="                        { printf("SUBTRACT_ASSIGN_OPERATOR\n"); }
"*="                        { printf("MULTIPLY_ASSIGN_OPERATOR\n"); }
"/="                        { printf("DIVIDE_ASSIGN_OPERATOR\n"); }
"%="                        { printf("MODULUS_ASSIGN_OPERATOR\n"); }
"&="                        { printf("AND_ASSIGN_OPERATOR\n"); }
"|="                        { printf("OR_ASSIGN_OPERATOR\n"); }
"^="                        { printf("XOR_ASSIGN_OPERATOR\n"); }
"<<="                       { printf("LEFT_SHIFT_ASSIGN_OPERATOR\n"); }
">>="                       { printf("RIGHT_SHIFT_ASSIGN_OPERATOR\n"); }
">>>="                      { printf("UNSIGNED_RIGHT_SHIFT_ASSIGN_OPERATOR\n"); }

"=="                        { printf("EQUAL_OPERATOR\n"); }
"!="                        { printf("NOT_EQUAL_OPERATOR\n"); }
"<"                         { printf("LESS_THAN_OPERATOR\n"); }
"<="                        { printf("LESS_EQUAL_OPERATOR\n"); }
">"                         { printf("GREATER_THAN_OPERATOR\n"); }
">="                        { printf("GREATER_EQUAL_OPERATOR\n"); }

"&&"                        { printf("LOGICAL_AND_OPERATOR\n"); }
"||"                        { printf("LOGICAL_OR_OPERATOR\n"); }

"&"                         { printf("BITWISE_AND_OPERATOR\n"); }
"|"                         { printf("BITWISE_OR_OPERATOR\n"); }
"^"                         { printf("BITWISE_XOR_OPERATOR\n"); }

"<<"                        { printf("LEFT_SHIFT_OPERATOR\n"); }
">>"                        { printf("RIGHT_SHIFT_OPERATOR\n"); }
">>>"                       { printf("UNSIGNED_RIGHT_SHIFT_OPERATOR\n"); }

"?"                         { printf("TERNARY_QUESTION_OPERATOR\n"); }
":"                         { printf("TERNARY_COLON_OPERATOR\n"); }

"->"                        { printf("LAMBDA_OPERATOR\n"); }
{ID}                        { printf("IDENTIFIER(%s)\n", yytext); }
{INT_LITERAL}               { printf("INT_LITERAL(%s)\n", yytext); }
{FLOAT_LITERAL}             { printf("FLOAT_LITERAL(%s)\n", yytext); }
{STRING_LITERAL}            { printf("STRING_LITERAL(%s)\n", yytext); }
{CHAR_LITERAL}              { printf("CHAR_LITERAL(%s)\n", yytext); }

"("                         { printf("LPAREN\n"); }
")"                         { printf("RPAREN\n"); }
"{"                         { printf("LBRACE\n"); }
"}"                         { printf("RBRACE\n"); }
"["                         { printf("LBRACKET\n"); }
"]"                         { printf("RBRACKET\n"); }
";"                         { printf("SEMICOLON\n"); }
","                         { printf("COMMA\n"); }
"."                         { printf("DOT\n"); }

"@"{ID}                     { printf("ANNOTATION(%s)\n", yytext); }

[ \t\r]+                    {  }
\n                          {  }

.                           { printf("UNKNOWN(%s) \n", yytext); }

%%

int main(int argc, char **argv) {
    if(argc > 1) {
        FILE *f = fopen(argv[1], "r");
        if(!f) {
            perror("Could not open file");
            return 1;
        }
        yyin = f;
    }
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
