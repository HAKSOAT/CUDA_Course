# CUDA course examples

This repository accompanies the Udemy course [Mastering GPU Parallel Programming with CUDA: (HW & SW)](https://www.udemy.com/course/mastering-gpu-parallel-programming-with-cuda/).

It contains CUDA examples and supporting files for course topics such as vector addition, profiling, matrix addition, warp divergence, vector reduction, and matrix multiplication.

## Find examples by topic

The folder numbers are legacy repository labels, not a reliable index of the current Udemy section numbers. For example, `Section008` contains vector-reduction examples, while the current course outline has a separate debugging-tools section before vector reduction. Use the topic names below to find the relevant files.

| Course topic | Start here |
| --- | --- |
| CUDA introduction: threads and blocks | [`Section003/hello_world_threads_blocks.cu`](Section003/hello_world_threads_blocks.cu) |
| CUDA introduction: warp IDs | [`Section003/hello_world_warp_ids.cu`](Section003/hello_world_warp_ids.cu) |
| Vector addition | [`Section003/vector_add.cu`](Section003/vector_add.cu), [`Section004/`](Section004/), [`Section005/project_vector_addition.cu`](Section005/project_vector_addition.cu) |
| Device properties and maximum warps per SM | [`Section004/device_properties.cu`](Section004/device_properties.cu), [`Section004/max_warps_per_sm.cu`](Section004/max_warps_per_sm.cu) |
| Vector-add profiling and performance analysis | [`Section005/`](Section005/) — Nsight scripts, block-size examples, graphs, and the performance-analysis slides |
| 2D indexing and matrix addition | [`Section006/`](Section006/) |
| Warp divergence | [`Section007/`](Section007/) |
| Vector reduction, including shared-memory and shuffle variants | [`Section008/`](Section008/) |
| Matrix multiplication, including naive, tiled, WMMA, cuBLAS, and CUTLASS examples | [`Section010/`](Section010/), [`Section011/`](Section011/), [`Section010/tiled_matrix_multiply.cu`](Section010/tiled_matrix_multiply.cu) |

The examples are individual course files rather than one unified application. Build requirements and commands may differ by example; the `Section011/test/Makefile` covers the examples in that directory.
