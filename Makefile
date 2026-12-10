CC = gcc
CFLAGS = -Wall -Wextra

all: interpretador

parser.tab.c parser.tab.h: parser.y
	bison -d parser.y

lex.yy.c: lexer.l parser.tab.h
	flex lexer.l

interpretador: parser.tab.c lex.yy.c main.c tabela.c tabela.h
	$(CC) $(CFLAGS) -o interpretador parser.tab.c lex.yy.c main.c tabela.c

clean:
	rm -f interpretador lex.yy.c parser.tab.c parser.tab.h

.PHONY: all clean