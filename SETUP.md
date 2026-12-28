# 실행 환경 준비

## 1. 내 PC에 NVIDIA GPU가 있는지 확인

Windows에서는 작업 관리자의 **성능 > GPU**에서 이름을 볼 수 있습니다. 터미널에서는 다음 명령을 씁니다.

```
nvidia-smi
```

GPU 이름이 담긴 표가 나오면 A로, 명령이 없거나 AMD Radeon, Intel, Apple GPU라면 B로 갑니다.

## A. NVIDIA GPU가 있는 PC

1. [CUDA Toolkit](https://developer.nvidia.com/cuda-downloads)을 운영체제에 맞게 설치합니다. Windows에서는 Visual Studio의 C++ 빌드 도구도 필요합니다.
2. 새 터미널에서 `nvcc --version`이 나오는지 확인합니다.
3. 단계 폴더에서 빌드하고 실행합니다.

```
cd 01-first-kernel
nvcc hello.cu -o hello
./hello
```

Windows에서는 `-o hello.exe`로 만들고 `.\hello.exe`로 실행합니다.

오래된 GPU는 최신 Toolkit이 지원하지 않을 수 있습니다. GPU의 compute capability를 [NVIDIA 목록](https://developer.nvidia.com/cuda-gpus)에서 찾고, `nvcc --list-gpu-arch`의 출력에 있는지 확인하세요. 예를 들어 7.5는 `compute_75`입니다.

## B. Google Colab

1. [Colab](https://colab.research.google.com/)에서 **파일 > 노트 업로드**로 단계 폴더의 `.ipynb` 파일을 엽니다.
2. **런타임 > 런타임 유형 변경**에서 GPU(T4 등)를 고릅니다.
3. 첫 번째 셀을 실행해 `nvidia-smi`와 `nvcc --version`이 모두 나오는지 확인합니다.

Colab은 런타임이 끝나면 만든 파일을 지웁니다. 채운 코드는 노트북을 저장하거나 이 저장소의 `.cu` 파일로 옮겨 두세요.

Colab의 CUDA 버전은 기준 문서보다 낮을 수 있습니다. 01단계는 기본 기능만 써서 문제가 없을 것으로 봅니다.
