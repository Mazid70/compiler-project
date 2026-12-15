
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

%define parse.error detailed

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
           if ($3 <= 0)
           {
               cout << "Error: Amount must be greater than zero!" << endl;
           }
           else
           {
               addExpense($2, $3);
           }
       }
     ;

Line : ADD CATEGORY '-' NUMBER EOL
       {
           cout << "Error: Negative amount is not allowed!" << endl;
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

Line : error EOL
       {
           cout << "Error: Invalid command or syntax!" << endl;
           cout << "Please use ADD, SHOW, TOTAL, or LIST." << endl;

           yyerrok;
       }
     ;

%%

void yyerror(const char *s)
{
    cout << "Syntax Error: " << s << endl;
}
