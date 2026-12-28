// 스레드마다 자기 위치를 출력한다. 고칠 곳은 없다.
// 실행하기 전에 몇 줄이 어떤 순서로 나올지 notes.md에 먼저 적어 보자.
#include <cstdio>
#include <cstdlib>
#include <cuda_runtime.h>

#define CUDA_CHECK(expr)                                                       \
  do {                                                                         \
    cudaError_t err = (expr);                                                  \
    if (err != cudaSuccess) {                                                  \
      fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__,                       \
              cudaGetErrorString(err));                                        \
      exit(EXIT_FAILURE);                                                      \
    }                                                                          \
  } while (0)

// __global__: CPU에서 호출하고 GPU에서 실행되는 함수(커널)
__global__ void hello() {
  printf("block %d / %d, thread %d / %d\n",
         (int)blockIdx.x, (int)gridDim.x, (int)threadIdx.x, (int)blockDim.x);
}

int main() {
  // <<<블록 개수, 블록 하나의 스레드 개수>>>
  hello<<<2, 4>>>();
  CUDA_CHECK(cudaGetLastError());

  // 커널 호출은 GPU 작업이 끝나기 전에 돌아온다. 여기서 끝날 때까지 기다린다.
  CUDA_CHECK(cudaDeviceSynchronize());
  return 0;
}
