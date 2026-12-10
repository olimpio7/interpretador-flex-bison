#include <stdio.h>
#include <string.h>
#include "tabela.h"

typedef struct {
    char nome[MAX_NOME];
    double valor;
} Variavel;

static Variavel tabela[MAX_VARIAVEIS];
static int total_variaveis = 0;

void definir_variavel(const char *nome, double valor) {
    // se ja existir, so atualiza o valor
    for (int i = 0; i < total_variaveis; i++) {
        if (strcmp(tabela[i].nome, nome) == 0) {
            tabela[i].valor = valor;
            return;
        }
    }

    if (total_variaveis >= MAX_VARIAVEIS) {
        fprintf(stderr, "Erro: limite de variaveis atingido\n");
        return;
    }

    // adiciona no final da tabela
    strncpy(tabela[total_variaveis].nome, nome, MAX_NOME - 1);
    tabela[total_variaveis].nome[MAX_NOME - 1] = '\0';
    tabela[total_variaveis].valor = valor;
    total_variaveis++;
}

double obter_variavel(const char *nome) {
    for (int i = 0; i < total_variaveis; i++) {
        if (strcmp(tabela[i].nome, nome) == 0) {
            return tabela[i].valor;
        }
    }

    fprintf(stderr, "Erro: variavel '%s' nao declarada\n", nome);
    return 0.0;
}