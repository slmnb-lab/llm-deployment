#!/usr/bin/env bash
set -e

# 参数配置
DEFAULT_MODEL=${1:-qwen3:32b}
IMAGE_NAME=${2:-ollama-qwen3}
IMAGE_TAG=${3:-v$(date +%Y%m%d)}

echo "Building image: $IMAGE_NAME:$IMAGE_TAG with model: $DEFAULT_MODEL"

# 构建镜像
docker build \
    --build-arg DEFAULT_MODEL=$DEFAULT_MODEL \
    -t $IMAGE_NAME:$IMAGE_TAG \
    .

echo "Build completed!"
echo "Tags: $IMAGE_NAME:$IMAGE_TAG"
echo ""
echo "Usage:"
echo "  docker run -d -p 11434:11434 -p 3000:3000 $IMAGE_NAME:$IMAGE_TAG"
echo "  docker run -d -p 11434:11434 -p 3000:3000 -e DEFAULT_MODEL=qwen3:32b $IMAGE_NAME:$IMAGE_TAG" 