%{
#include <stdio.h>
%}

VERB      is|am|are|were|was|be|being|been|do|does|did|will|would|should|can|could|has|have|had|go
WORD      [A-Za-z]+

%%

{VERB}    { printf("VERB: %s\n", yytext); }
{WORD}    ;   /* any other word: ignore */
.|\n      ;   /* whitespace / punctuation: ignore */

%%

int yywrap(void) { 
    return 1; 
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {
            perror(argv[1]);
            return 1;
        }
    }
    yylex();
    if (argc > 1)
        fclose(yyin);
    return 0;
}
