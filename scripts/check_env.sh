#!/usr/bin/env bash
# 개발 환경 점검 (읽기 전용). 아무것도 설치하거나 바꾸지 않는다.
# 사용법: bash scripts/check_env.sh | tee env_report.txt

section() { printf '\n===== %s =====\n' "$1"; }
have() { command -v "$1" >/dev/null 2>&1; }
ver() {
  local name="$1"; shift
  if have "$name"; then
    printf '%-12s %s\n' "$name" "$("$name" "$@" 2>&1 | head -n1)"
  else
    printf '%-12s (없음)\n' "$name"
  fi
}

section "기기 / OS"
echo "점검 시각   $(date '+%Y-%m-%d %H:%M')"
echo "호스트      $(hostname)"
[ -r /etc/os-release ] && echo "OS          $(. /etc/os-release; echo "$PRETTY_NAME")"
echo "커널        $(uname -r)"
if grep -qi microsoft /proc/version 2>/dev/null; then
  echo "환경        WSL (Windows 위)"
elif have systemd-detect-virt && [ "$(systemd-detect-virt 2>/dev/null)" != "none" ]; then
  echo "환경        가상 머신: $(systemd-detect-virt 2>/dev/null)"
else
  echo "환경        네이티브 Linux"
fi
have lscpu && echo "CPU         $(lscpu | sed -n 's/^Model name:[[:space:]]*//p' | head -n1)"
echo "코어        $(nproc 2>/dev/null)"
have free && echo "RAM         $(free -h | awk '/^Mem:/{print $2" 전체, "$7" 사용 가능"}')"
echo "디스크(/)   $(df -h / | awk 'NR==2{print $4" 남음 / "$2}')"
echo "디스크(~)   $(df -h "$HOME" | awk 'NR==2{print $4" 남음 / "$2}')"
if [ -r /etc/wsl.conf ]; then
  echo "--- /etc/wsl.conf"
  cat /etc/wsl.conf
fi
echo "systemd     $( [ -d /run/systemd/system ] && echo 사용 중 || echo 사용 안 함)"

section "GPU / CUDA"
if have nvidia-smi; then
  nvidia-smi --query-gpu=name,driver_version,memory.total --format=csv,noheader 2>&1
else
  echo "nvidia-smi  (없음)"
  have lspci && lspci 2>/dev/null | grep -iE 'vga|3d' || true
fi
ver nvcc --version
ls -d /usr/local/cuda* 2>/dev/null || echo "/usr/local/cuda*  (없음)"

section "빌드 도구"
ver gcc --version
ver g++ --version
ver clang --version
ver cmake --version
ver make --version
ver ninja --version
ver gdb --version

section "Python"
ver python3 --version
echo "python3 위치:"; which -a python3 python 2>/dev/null | sed 's/^/  /'
ver pip3 --version
echo "VIRTUAL_ENV  ${VIRTUAL_ENV:-(없음)}"
echo "--user 패키지 수  $(python3 -m pip list --user 2>/dev/null | tail -n +3 | wc -l)"
if have conda; then
  echo "conda        $(conda --version 2>&1), base: $(conda info --base 2>/dev/null)"
  echo "auto_activate_base  $(conda config --show auto_activate_base 2>/dev/null | awk '{print $2}')"
  echo "CONDA_PREFIX ${CONDA_PREFIX:-(비활성)}"
else
  echo "conda        (없음)"
fi

section "ROS 2"
if [ -d /opt/ros ]; then echo "/opt/ros: $(ls /opt/ros)"; else echo "/opt/ros     (없음)"; fi
echo "ROS_DISTRO   ${ROS_DISTRO:-(설정 안 됨)}"
have ros2 && echo "ros2         $(command -v ros2)"

section "Docker"
ver docker --version
if have docker; then
  docker info --format '서버 {{.ServerVersion}}, 런타임 {{.DefaultRuntime}}' 2>&1 | head -n1
  docker context show 2>/dev/null | sed 's/^/context      /'
fi
echo "docker 그룹  $(id -nG | tr ' ' '\n' | grep -qx docker && echo 포함 || echo 미포함)"
have nvidia-ctk && echo "nvidia-ctk   $(nvidia-ctk --version 2>&1 | head -n1)"

section "Git / SSH"
ver git --version
echo "user.name    $(git config --global user.name 2>/dev/null || echo '(없음)')"
echo "user.email   $(git config --global user.email 2>/dev/null || echo '(없음)')"
echo "SSH 공개키:"
if compgen -G "$HOME/.ssh/*.pub" >/dev/null; then ls ~/.ssh/*.pub | sed 's/^/  /'; else echo "  (없음)"; fi

section "셸 설정 (~/.bashrc 에서 source/export/conda/alias 줄)"
grep -nE '^[^#]*(source|export|conda|alias|\. )' ~/.bashrc 2>/dev/null || echo "(해당 줄 없음)"

section "PATH"
echo "$PATH" | tr ':' '\n' | nl
echo "Windows 경로(/mnt/c) 개수: $(echo "$PATH" | tr ':' '\n' | grep -c '^/mnt/c')"

section "apt 상태"
echo "고정된(hold) 패키지: $(apt-mark showhold 2>/dev/null | tr '\n' ' ')"
if dpkg --audit 2>/dev/null | grep -q .; then
  echo "dpkg 문제 있음:"; dpkg --audit 2>/dev/null | head -n 20
else
  echo "dpkg 문제 없음"
fi

echo
echo "점검 끝. 이 출력은 아무것도 바꾸지 않았다."
