#!/bin/bash
set -e

IMAGE="ghcr.io/nextdv/heartbeat-server:demo"

echo "=== 1. feat/demo-server 체크아웃 ==="
git fetch origin feat/demo-server
git checkout feat/demo-server

echo "=== 2. Docker 이미지 빌드 ==="
docker build -t "$IMAGE" .

echo "=== 3. GHCR 푸시 ==="
# 미로그인 상태라면: docker login ghcr.io -u <GitHub계정>
docker push "$IMAGE"

echo "=== 4. 서버 배포 ==="
echo "아래 명령어를 Lightsail 서버에서 실행하세요:"
echo ""
echo "  sudo kubectl set image deployment/heartbeat heartbeat=$IMAGE -n heartbeat"
echo "  sudo kubectl rollout status deployment/heartbeat -n heartbeat --timeout=120s"
echo ""
echo "=== 데모 종료 후 원복 ==="
echo "  sudo kubectl set image deployment/heartbeat heartbeat=ghcr.io/nextdv/heartbeat-server:latest -n heartbeat"
echo "  sudo kubectl rollout status deployment/heartbeat -n heartbeat --timeout=120s"
