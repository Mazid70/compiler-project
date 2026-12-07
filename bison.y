%{
#include <iostream>
using namespace std;

int yylex();
void yyerror(const char *s);

void addExpense(char* category, int amount);
void showCategory(char* category);
void showTotal();
void listExpenses();
%}

%union {
    int num;
    char* str;
}

%token ADD SHOW TOTAL LIST
%token <str> CATEGORY
%token <num> NUMBER
%token EOL

%%

S : Lines
  ;

Lines : Lines Line
      | Line
      | /* Empty */
      ;

Line : ADD CATEGORY NUMBER EOL
       {
           addExpense($2, $3);
       }
     ;

Line : SHOW CATEGORY EOL
       {
           showCategory($2);
       }
     ;

Line : TOTAL EOL
       {
           showTotal();
       }
     ;

Line : LIST EOL
       {
           listExpenses();
       }
     ;

Line : EOL
     ;

%%

void yyerror(const char *s)
{
    cout << "Syntax Error: " << s << endl;
}