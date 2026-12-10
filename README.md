# Interpretador com Flex e Bison

Trabalho Pratico III de Compiladores. E um interpretador simples feito em C usando Flex e Bison.

## O que ele faz

- Cria e usa variaveis (`a = 10`)
- Faz contas com `+`, `-`, `*`, `/`, parenteses e numero negativo
- Tem as funcoes `sqrt(x)` e `pow(x, y)`
- Tem `if` com `>`, `<`, `>=`, `<=`, `==` e `!=` (roda atribuicao ou `print` na linha de baixo)
- Tem `print` para mostrar texto entre aspas, variaveis e contas separados por virgula

## O que precisa ter instalado

- `gcc`
- `flex`
- `bison`
- `make`

## Como compilar

```bash
make
```

## Como rodar os testes

Os arquivos de teste estao na pasta `testes/`. Depois de compilar, e so rodar:

```bash
./interpretador testes/exemplo.txt
./interpretador testes/condicionais.txt
./interpretador testes/expressoes.txt
./interpretador testes/erros.txt
```

## Limpar os arquivos gerados

```bash
make clean
```

## Arquivos do projeto

- `lexer.l` - analisador lexico (Flex)
- `parser.y` - analisador sintatico (Bison)
- `tabela.h` e `tabela.c` - guarda as variaveis
- `main.c` - abre o arquivo ou le do teclado e chama o parser
- `Makefile` - compila tudo
- `testes/` - arquivos de teste