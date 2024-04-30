#ifndef QEMU_FUZZ_H
#define QEMU_FUZZ_H

void qemu_fuzzer_callback(void);
int qemu_fuzzer_rand_int_between(int min, int max);
void qemu_fuzzer_log(const char *msg, ...) __attribute__ ((format (gnu_printf, 1, 2)));;

#endif
