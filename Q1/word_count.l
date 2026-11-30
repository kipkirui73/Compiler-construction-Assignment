%{
#include <stdio.h>
static int wordCount = 0;
static long totalSize = 0; /* sum of yyleng for every word */
%}

WORD [A-Za-z]+

%%

{WORD}          { wordCount++; totalSize += yyleng; }
[ \t\r\n\f\v]+  ; /* skip whitespace */
.               ; /* skip punctuation / any other character */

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
    printf("Number of words : %d\n", wordCount);
    printf("Total size of words (chars): %ld\n", totalSize);
    if (argc > 1) fclose(yyin);
    return 0;
}
