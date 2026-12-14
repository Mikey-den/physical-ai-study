# 개발 환경

## 현재 상태: 노트북 (2026-12-14 기준)
| 항목 | 값 |
| --- | --- |
| 하드웨어 | i5-8250U (4코어), RAM 8GB (WSL에 7.6GiB), GeForce MX150 2GB |
| OS | Windows 11 + WSL2 Ubuntu 24.04.2 LTS (배포판 이름 `Ubuntu`), 커널 6.6.87.2 |
| WSL 설정 | systemd 사용, 기본 사용자 지정 (`/etc/wsl.conf`) |
| GPU | WSL에서 `nvidia-smi` 보임 (드라이버 566.36). CUDA 툴킷 없음 (노트북은 GPU 작업 안 함) |
| 빌드 도구 | gcc/g++ 13.3.0, cmake 3.28.3, make 4.3. 없음: clang, ninja, gdb |
| Python | 3.12.3 (`/usr/bin/python3`), pip 24.0, `--user` 패키지 0개, conda 없음 |
| ROS 2 | 없음 (P1에서 Jazzy 설치 예정) |
| Docker | 없음 |
| Git | 2.43.0, 계정 Mikey-den (Windows 쪽도 같음) |
| SSH 키 (WSL) | 없음 (P0 과제 D에서 직접 생성) |
| PATH | Windows 경로 40개가 뒤에 붙음 (`/mnt/c/...`: Windows Python 3.11/3.13, MinGW, Windows Git, CUDA 11.8 등) |
| apt | hold 패키지 없음, dpkg 문제 없음 |

## 현재 상태: 집 컴퓨터 (미점검)
| 항목 | 값 |
| --- | --- |
| GPU | RTX (모델 미확인) |

## 변경 로그
| 날짜 | 기기 | 무엇을 | 왜 | 되돌리는 법 |
| --- | --- | --- | --- | --- |
| 2026-12-14 | 노트북 | 홈 폴더의 `~/.git` 삭제 (커밋 0개, 스테이징만 된 상태) | 셋업 중 `unzip` 실패로 홈에서 `git init && git add .`가 실행됨. `.bash_history`가 스테이징돼 있었음 | 되돌릴 필요 없음 (파일 자체는 그대로) |
| 2026-12-14 | 노트북 | `~/physical-ai-study` 생성 (zip을 `python3 -m zipfile`로 해제) | 공부 저장소 시작. `unzip` 미설치라 sudo 없이 풂 | `rm -rf ~/physical-ai-study` |
| 2026-12-14 | 노트북 | WSL `git config --global` user.name=Mikey-den, user.email, init.defaultBranch=main | 커밋에 필요. 모든 프로젝트를 GitHub Mikey-den 계정에 올림 | `git config --global --unset <키>` |
| 2026-12-14 | 노트북 | Windows `git config --global` user.name/email을 예전 계정 → Mikey-den으로 변경 | WSL과 같은 계정으로 통일 | Windows에서 `git config --global user.name/user.email`을 예전 값으로 다시 설정 |
| 2026-12-14 | 노트북 | WSL `credential.helper`를 Windows Git Credential Manager로 지정 | WSL에서 https push 시 브라우저 로그인 사용 | `git config --global --unset credential.helper` |
| 2026-12-14 | 노트북 | WSL 전체 백업 `wsl --export Ubuntu ... --format tar.gz` (1.1GB, Windows 사용자 폴더 `wsl-backup\ubuntu-clean-20261214.tar.gz`) | 깨끗한 환경 스냅샷. 환경이 꼬이면 이 상태로 복구 | 복구: `wsl --unregister Ubuntu` 후 `wsl --import Ubuntu <설치 폴더> <백업 파일>` (백업 이후 파일은 사라지니 먼저 push) |
