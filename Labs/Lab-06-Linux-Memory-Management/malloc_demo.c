#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>

int main() {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n\n", getpid());
    size_t small_size = 10 * 1024; // 10 KB (< 128 KB -> brk)
    void *small_ptr = malloc(small_size);
    printf("1. Requesting Small Allocation (%zu bytes)...\n   Address: %p (Allocated via Heap/brk)\n\n", small_size, small_ptr);
    size_t large_size = 500 * 1024; // 500 KB (>= 128 KB -> mmap)
    void *large_ptr = malloc(large_size);
    printf("2. Requesting Large Allocation (%zu bytes)...\n   Address: %p (Allocated via mmap)\n\n", large_size, large_ptr);
    printf("3. Freeing Small Allocation...\n");
    free(small_ptr);
    printf("4. Freeing Large Allocation...\n");
    free(large_ptr);
    return 0;
}
