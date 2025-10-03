#include <stdio.h>

int main() {
    long N = 10000;   // Check numbers up to N
    long count = 0;

    for (long i = 2; i <= N; i++) {
        int is_prime = 1;
        for (long j = 2; j < i; j++) {
            if (i % j == 0) {
                is_prime = 0;
                break;
            }
        }
        if (is_prime) count++;
    }

    printf("Primes <= %ld: %ld\n", N, count);

    return 0;
}

