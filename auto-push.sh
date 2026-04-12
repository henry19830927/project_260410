#!/bin/bash

# 자동 업데이트 스크립트 (auto-push.sh)
echo "GitHub 자동 업데이트가 시작되었습니다..."

while true; do
  # 수정된 파일이 있는지 확인
  if [[ -n $(git status -s) ]]; then
    echo "$(date): 변경 사항이 발견되었습니다. GitHub에 업데이트 중..."
    git add .
    git commit -m "Auto-update: $(date)"
    git push origin main
    echo "업데이트 완료."
  fi
  # 10초마다 확인 (너무 자주 하면 서버 부하가 있을 수 있음)
  sleep 10
done
