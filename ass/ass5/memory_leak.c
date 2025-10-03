#include <stdio.h>
#include <stdlib.h>

int main() {
    int *ptr1 = (int *)malloc(sizeof(int) * 5); // Memory allocated but never freed
    int *ptr2 = (int *)malloc(sizeof(int) * 10); // Another leak

    for(int i = 0; i < 5; i++) {
        ptr1[i] = i * 2;
        printf("ptr1[%d] = %d\n", i, ptr1[i]);
    }

    // ptr2 is never used and never freed
    // ptr1 is also never freed

    printf("Program finished\n");

    return 0;
}

