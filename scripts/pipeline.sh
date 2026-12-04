#!/bin/bash
set -e
IMAGE="lab14-app"
CONTAINER="lab14-pipeline-container"
echo "=============================="
echo "CI/CD PIPELINE START"
echo "=============================="
echo "[1/5] Environment check"
python3 --version
docker --version
echo "[2/5] Tests"
python3 tests/test_main.py
echo "[3/5] Git check"
git log -1 --oneline
git status --short
echo "[4/5] Docker build"
docker build -t "$IMAGE" .
echo "[5/5] Container run"
docker rm -f "$CONTAINER" 2>/dev/null || true
docker run --name "$CONTAINER" "$IMAGE"
echo "=============================="
echo "PIPELINE SUCCESS"
echo "=============================="
