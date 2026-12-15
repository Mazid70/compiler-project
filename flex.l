
%option noyywrap

%{
#include "bison.tab.h"
#include <cstdlib>
#include <cstring>
#include <iostream>

using namespace std;
%}

%%

[aA][dD][dD] {
    return ADD;
}

[sS][hH][oO][wW] {
    return SHOW;
}

[tT][oO][tT][aA][lL] {
    return TOTAL;
}

[lL][iI][sS][tT] {
    return LIST;
}

[a-zA-Z]+ {
    yylval.str = strdup(yytext);
    return CATEGORY;
}

[0-9]+ {
    yylval.num = atoi(yytext);
    return NUMBER;
}

[ \t]+ {
    /* Ignore spaces and tabs */
}

\n {
    return EOL;
}

. {
    cout << "Lexical Error: Invalid character '"
         << yytext[0] << "'" << endl;

    return yytext[0];
}

%%
