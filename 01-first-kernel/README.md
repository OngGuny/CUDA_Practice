# 01. 첫 커널: 스레드, 블록, 그리드

목표는 하나입니다. **스레드가 자기 번호로 맡을 데이터를 찾는 방법**을 이해하고 배열 덧셈 커널을 직접 완성합니다.

## 1. 읽기

가이드에서 아래 부분만 읽습니다.

| 어디 | 무엇을 찾으며 읽을까 |
|---|---|
| [1.1 Introduction](https://docs.nvidia.com/cuda/cuda-programming-guide/01-introduction/introduction.html) | CPU와 GPU는 무엇을 잘하도록 다르게 만들어졌나 |
| [1.2 Programming Model](https://docs.nvidia.com/cuda/cuda-programming-guide/01-introduction/programming-model.html)의 1.2.1 ~ 1.2.2.2 | host, device, kernel, thread block, grid, warp의 뜻. Thread Block Clusters는 건너뛴다 |
| [2.1 Intro to CUDA C++](https://docs.nvidia.com/cuda/cuda-programming-guide/02-basics/intro-to-cuda-cpp.html)의 2.1.1 ~ 2.1.4 | `__global__`, `<<< >>>`, `threadIdx`, `blockIdx`. 2.1.3.2 명시적 메모리 관리는 02단계에서 다룬다 |

2.1.5에는 배열 덧셈 완성 코드가 있습니다. 아래 실습을 끝낸 다음 비교해 보세요.

## 2. 예상하고 실행하기: `hello.cu`

커널을 `<<<2, 4>>>`로 호출합니다. `notes.md`의 질문 1과 2에 답을 적은 다음 실행합니다.

```
nvcc hello.cu -o hello
./hello
```

여러 번 실행해 보고, `<<<4, 2>>>`로도 바꿔 봅니다.

## 3. 직접 채우기: `vec_add.cu`

`TODO` 세 곳을 채웁니다. 채우기 전에도 빌드는 되고, 실행하면 `FAIL`이 나옵니다.

```
nvcc vec_add.cu -o vec_add
./vec_add
./vec_add 1
./vec_add 256
./vec_add 257
./vec_add 1000000
```

다섯 번 모두 `PASS`가 나오면 완성입니다.

<details>
<summary>TODO 1 힌트</summary>

블록 크기가 4라면 1번 블록의 0번 스레드는 4번 원소를 맡아야 합니다. 내 앞의 블록들이 원소를 몇 개 맡았는지 생각해 보세요.
</details>

<details>
<summary>TODO 2 힌트</summary>

원소가 1000개이고 블록 크기가 256이면 스레드는 1024개가 만들어집니다. 남는 24개는 무엇을 해야 할까요?
</details>

<details>
<summary>TODO 3 힌트</summary>

`1000 / 256`은 정수 나눗셈이라 3입니다. 3개면 충분한가요? 올림 나눗셈이 필요합니다.
</details>

## 4. 일부러 망가뜨리기

한 번에 하나씩 바꿔서 실행하고, 결과를 `notes.md`에 적은 뒤 되돌립니다.

1. TODO 2에서 넣은 범위 검사를 지운다.
2. `BLOCK_SIZE`를 2048로 바꾼다.
3. `cudaDeviceSynchronize()` 줄을 지운다. 결과가 매번 같다는 보장이 없고, Windows에서는 프로그램이 비정상 종료될 수도 있다.

## C++이 낯설다면

| 코드 | 뜻 |
|---|---|
| `float* a` | float가 들어 있는 메모리의 주소. 배열의 시작을 가리킨다 |
| `a[i]` | 그 주소에서 i번째 칸. Java와 달리 범위를 검사해 주지 않는다 |
| `&a` | 변수 `a` 자체의 주소. 함수가 `a`에 값을 채워 넣을 수 있게 넘긴다 |
| `cudaFree(a)` | 가비지 컬렉터가 없으므로 직접 메모리를 돌려준다 |
