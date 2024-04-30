#include "qemu_fuzz.h"

#include <stdarg.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

void qemu_fuzz_generate_random_input_event(void);

static uint32_t rngState = 1234567U;

void qemu_fuzzer_callback(void) {
    if (getenv("QEMU_FUZZER_INPUTS"))
      qemu_fuzz_generate_random_input_event();
}

int qemu_fuzzer_rand_int_between(int min, int max) {
    rngState = rngState * 1664525U + 1013904223U; // simple LCG rng
    int length = max - min;
    return min + rngState % length;
}


void qemu_fuzzer_log(const char *msg, ...) {
    if (getenv("QEMU_FUZZER_VERBOSE") == 0)
        return;
    fprintf(stderr, "\e[1;33m" "QEMU FUZZER: ");
    va_list args;
    va_start(args, msg);
    vfprintf(stderr, msg, args);
    va_end(args);
    fprintf(stderr, "\e[0m");
}
