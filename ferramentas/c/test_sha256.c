#include "el26_sha256.h"

#include <stdio.h>
#include <string.h>

static int falhas = 0;

static void conferir(const char *entrada, const char *esperado, const char *descricao) {
    char hex[65];
    if (el26_sha256_buffer_hex((const uint8_t *)entrada, strlen(entrada), hex) != 0 || strcmp(hex, esperado) != 0) {
        fprintf(stderr, "FALHA: %s\n", descricao);
        ++falhas;
    }
}

int main(void) {
    conferir("", "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855", "vetor NIST vazio");
    conferir("abc", "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad", "vetor NIST abc");
    conferir("abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq",
             "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1", "vetor NIST 448 bits");
    if (falhas != 0) {
        fprintf(stderr, "test_sha256: %d falha(s)\n", falhas);
        return 1;
    }
    printf("test_sha256: OK (3 vetores NIST)\n");
    return 0;
}
