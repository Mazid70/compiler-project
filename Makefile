all:
	bison -d bison.y
	flex flex.l
	g++ bison.tab.c lex.yy.c main.cpp -o expense

run: all
	./expense

clean:
	rm -f bison.tab.c bison.tab.h lex.yy.c expense *.o