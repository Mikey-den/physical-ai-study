# physical-ai-study

로봇 AI 배포 엔지니어를 목표로, 학습된 로봇 AI 모델(인지·정책·VLA)을 엣지 하드웨어에서 제어 주기 안에 돌리고 시뮬레이션에서 수치로 검증하는 능력을 기르는 공부 기록입니다.

- 배경: 전자공학 전공, 모델 경량화(양자화·가지치기·KD) 연구 경험
- 기간: 2026-12 시작, 주 20시간 목표

## 진행 현황

| 단계 | 주제 | 폴더 | 상태 | 주요 결과 |
| --- | --- | --- | --- | --- |
| P0 | Linux·Git, C++, Docker | `p0-shell/`, `p0-cpp/` | 진행 중 | |
| P0 졸업 과제 | 센서 로그 분석기 (C++, CMake, Docker) | `p0-sensor-log-analyzer/` | 시작 전 | |
| P1 | ROS 2, 좌표계·기구학, 카메라 모델 | | 시작 전 | |
| P2 | Isaac Sim 합성 데이터, 경량 인지 모델 | | 시작 전 | |
| P3 | TensorRT INT8, 프로파일링, Roofline | | 시작 전 | |
| P4 | 모방학습(ACT·Diffusion Policy), 강화학습 | | 시작 전 | |
| P5 | VLA 추론·경량화 | | 시작 전 | |

## 환경

기기별 환경과 변경 이력은 [ENVIRONMENT.md](ENVIRONMENT.md)에 있습니다.

- 노트북: Windows 11 + WSL2 Ubuntu 24.04 (CPU 작업)
- 집 컴퓨터: Ubuntu 24.04 + NVIDIA RTX (GPU 작업)

## 공부 방식

- 과제 코드는 직접 작성하고, AI(Claude Code)는 개발 환경 구축과 코드 리뷰에 사용합니다.
- AI가 작성하거나 크게 고친 변경은 커밋 메시지에 `AI-assisted:`로 표시합니다.
- 결과는 가능한 한 수치(지연, 정확도, 성공률, 메모리)로 남깁니다.
