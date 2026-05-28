%{
#include <stdio.h>
%}

%%

[0-9]+      { printf("Number: %s\n", yytext); }
[a-zA-Z]+   { printf("Word: %s\n", yytext); }
\n          { return 0; }
.           ;

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter text: ");
    yylex();
    return 0;
}