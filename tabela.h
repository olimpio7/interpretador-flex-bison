#ifndef TABELA_H
#define TABELA_H

/* Tamanho maximo do nome de uma variavel e limite da tabela */
#define MAX_NOME 64
#define MAX_VARIAVEIS 256

/* Cria uma variavel nova ou atualiza o valor se ela ja existir */
void definir_variavel(const char *nome, double valor);

/* Retorna o valor da variavel pelo nome e retorna 0 se nao existir */
double obter_variavel(const char *nome);

#endif