%{
#include <stdio.h>
#include <string.h>

static void print_replaced(const char *text);
%}

WORD      [A-Za-z]+

%%

{WORD}    { print_replaced(yytext); }
.|\n      { ECHO; }      /* copy everything that is not a word */

%%

/* Replace "abc" by "ABC" inside the matched word. */
static void print_replaced(const char *text) {
    size_t i, n = strlen(text);
    for (i = 0; i < n; ) {
        if (i + 2 < n && text[i] == 'a' &&
            text[i + 1] == 'b' && text[i + 2] == 'c') {
            fputs("ABC", stdout);
            i += 3;
        } else {
            putchar(text[i++]);
        }
    }
}

int yywrap(void) { 
    return 1; 
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv, "r");
        if (yyin == NULL) {
            perror(argv);
            return 1;
        }
    }
    yylex();
    if (argc > 1)
        fclose(yyin);
    return 0;
}
