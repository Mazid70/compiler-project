
#include <iostream>
#include <fstream>
#include <string>
#include <limits>

using namespace std;

int totalExpense = 0;

const string FILE_NAME = "expenses.txt";

// Load previous expenses from file
void loadExpenses()
{
  ifstream file(FILE_NAME);

  string category;
  int amount;

  while (getline(file, category, '|'))
  {
    if (file >> amount)
    {
      totalExpense += amount;
    }

    file.ignore(numeric_limits<streamsize>::max(), '\n');
  }

  file.close();
}

// Add a new expense
void addExpense(char *category, int amount)
{
  ofstream file(FILE_NAME, ios::app);

  if (!file)
  {
    cout << "Error: Unable to open expense file!" << endl;
    return;
  }

  file << category << "|" << amount << endl;
  file.close();

  totalExpense += amount;

  cout << "\nExpense Added Successfully!" << endl;
  cout << "Category: " << category << endl;
  cout << "Amount: " << amount << " Tk" << endl;
}

// Show expense by category
void showCategory(char *category)
{
  ifstream file(FILE_NAME);

  string storedCategory;
  int amount;

  int categoryTotal = 0;
  bool found = false;

  while (getline(file, storedCategory, '|'))
  {
    if (file >> amount)
    {
      if (storedCategory == category)
      {
        categoryTotal += amount;
        found = true;
      }
    }

    file.ignore(numeric_limits<streamsize>::max(), '\n');
  }

  file.close();

  if (found)
  {
    cout << "\nCategory: " << category << endl;
    cout << "Total Amount: " << categoryTotal << " Tk" << endl;
  }
  else
  {
    cout << "\nCategory Not Found!" << endl;
  }
}

// Show total expense
void showTotal()
{
  cout << "\n============================" << endl;
  cout << "Total Expense: " << totalExpense << " Tk" << endl;
  cout << "============================" << endl;
}

// Show all expenses
void listExpenses()
{
  ifstream file(FILE_NAME);

  string category;
  int amount;

  cout << "\n======= EXPENSE LIST =======" << endl;

  bool found = false;

  while (getline(file, category, '|'))
  {
    if (file >> amount)
    {
      cout << "Category: " << category
           << " | Amount: " << amount
           << " Tk" << endl;

      found = true;
    }

    file.ignore(numeric_limits<streamsize>::max(), '\n');
  }

  file.close();

  if (!found)
  {
    cout << "No Expenses Found!" << endl;
  }

  cout << "============================" << endl;
}

int yyparse();

int main()
{
  loadExpenses();

  cout << "\n================================" << endl;
  cout << "  SMART EXPENSE ANALYZER" << endl;
  cout << "================================" << endl;

  cout << "\nAvailable Commands:" << endl;
  cout << "ADD food 250" << endl;
  cout << "SHOW food" << endl;
  cout << "TOTAL" << endl;
  cout << "LIST" << endl;

  cout << "\nPress Ctrl+D to finish input." << endl;
  cout << "--------------------------------" << endl;

  yyparse();

  return 0;
}
