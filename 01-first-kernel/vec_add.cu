// 두 배열을 더하는 커널 완성하기: c[i] = a[i] + b[i]
// TODO 세 곳을 채우면 PASS가 나온다.
//
// 사용법: ./vec_add [원소 개수]   (기본값 1000)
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

const int BLOCK_SIZE = 256;     // 블록 하나의 스레드 개수
const float UNTOUCHED = -1.0f;  // 커널이 쓰지 않은 칸을 알아보기 위한 값

__global__ void vecAdd(const float* a, const float* b, float* c, int n) {
  // TODO 1: 이 스레드가 맡을 원소의 번호를 구한다.
  int i = 0;

  // TODO 2: i가 배열 범위 안일 때만 계산하도록 막는다.
  c[i] = a[i] + b[i];
}

int main(int argc, char** argv) {
  int n = argc > 1 ? atoi(argv[1]) : 1000;
  if (n < 1 || n > 100000000) {
    fprintf(stderr, "원소 개수는 1 이상 1억 이하로 넣어 주세요.\n");
    return EXIT_FAILURE;
  }

  // 배열 뒤에 여유 칸을 둬서, 범위를 넘어 쓰면 검사에서 알 수 있게 한다.
  int capacity = n + BLOCK_SIZE;
  size_t bytes = capacity * sizeof(float);

  // 통합 메모리: CPU와 GPU가 같은 포인터로 접근한다.
  float *a, *b, *c;
  CUDA_CHECK(cudaMallocManaged(&a, bytes));
  CUDA_CHECK(cudaMallocManaged(&b, bytes));
  CUDA_CHECK(cudaMallocManaged(&c, bytes));

  for (int i = 0; i < capacity; i++) {
    a[i] = (float)(i % 1000);
    b[i] = (float)(i % 7);
    c[i] = UNTOUCHED;
  }

  // TODO 3: 원소 n개를 모두 처리하려면 블록이 몇 개 필요한지 구한다.
  int numBlocks = 1;

  vecAdd<<<numBlocks, BLOCK_SIZE>>>(a, b, c, n);
  CUDA_CHECK(cudaGetLastError());
  CUDA_CHECK(cudaDeviceSynchronize());

  // 결과 검사. 여기부터는 고치지 않아도 된다.
  bool pass = true;
  for (int i = 0; i < capacity; i++) {
    float expected = i < n ? a[i] + b[i] : UNTOUCHED;
    if (c[i] != expected) {
      printf("FAIL (n=%d): c[%d] = %g, 기대한 값 = %g%s\n", n, i, c[i], expected,
             i < n ? "" : " (배열 범위를 넘어서 썼음)");
      pass = false;
      break;
    }
  }
  if (pass) printf("PASS (n=%d, 블록 %d개)\n", n, numBlocks);

  CUDA_CHECK(cudaFree(a));
  CUDA_CHECK(cudaFree(b));
  CUDA_CHECK(cudaFree(c));
  return pass ? EXIT_SUCCESS : EXIT_FAILURE;
}
