#ifndef EL26_SHA256_H
#define EL26_SHA256_H

#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint32_t estado[8];
    uint64_t total_bits;
    uint8_t buffer[64];
    size_t usado;
} El26Sha256Ctx;

void el26_sha256_init(El26Sha256Ctx *ctx);
void el26_sha256_update(El26Sha256Ctx *ctx, const uint8_t *dados, size_t tamanho);
void el26_sha256_final(El26Sha256Ctx *ctx, uint8_t resumo[32]);
void el26_sha256_para_hex(const uint8_t resumo[32], char out_hex[65]);
int el26_sha256_buffer_hex(const uint8_t *dados, size_t tamanho, char out_hex[65]);
int el26_sha256_arquivo_hex(const char *caminho, char out_hex[65]);

#endif /* EL26_SHA256_H */
