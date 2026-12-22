#include <stdio.h>
#include "cuda_runtime.h"

__global__ void hello_world_threads_blocks()
{
    // Each thread reports its block and its position within that block.
    // The order of lines printed by different GPU threads is not deterministic.
    printf("Hello World from block %d, thread %d\n", blockIdx.x, threadIdx.x);
}

int main()
{
    const int blocks = 2;
    const int threads_per_block = 64;

    hello_world_threads_blocks<<<blocks, threads_per_block>>>();

    cudaError_t error = cudaGetLastError();
    if (error != cudaSuccess) {
        fprintf(stderr, "Kernel launch failed: %s\n", cudaGetErrorString(error));
        return 1;
    }

    error = cudaDeviceSynchronize();
    if (error != cudaSuccess) {
        fprintf(stderr, "Kernel execution failed: %s\n", cudaGetErrorString(error));
        return 1;
    }

    return 0;
}
