#!/bin/bash

# 设置错误时退出
set -e

# 默认参数
IMAGE_NAME="ollama-webui"
TAG="v$(date +%Y%m%d)"
DEFAULT_MODEL="qwen3:30b-a3b"
USE_OPTIMIZED=false

# 解析命令行参数
while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--tag)
            TAG="$2"
            shift 2
            ;;
        --latest)
            TAG="latest"
            shift
            ;;
        -n|--name)
            IMAGE_NAME="$2"
            shift 2
            ;;
        -m|--model)
            DEFAULT_MODEL="$2"
            shift 2
            ;;
        -o|--optimized)
            USE_OPTIMIZED=true
            shift
            ;;
        -h|--help)
            echo "Usage: $0 [OPTIONS]"
            echo "Options:"
            echo "  -t, --tag TAG        镜像标签 (默认: v当前日期)"
            echo "  --latest              使用latest标签"
            echo "  -n, --name NAME      镜像名称 (默认: ollama-webui)"
            echo "  -m, --model MODEL    默认模型 (默认: qwen3:30b-a3b)"
            echo "  -o, --optimized      使用优化版本Dockerfile"
            echo "  -h, --help           显示帮助信息"
            exit 0
            ;;
        *)
            echo "未知参数: $1"
            exit 1
            ;;
    esac
done

echo "开始构建Docker镜像..."
echo "镜像名称: $IMAGE_NAME:$TAG"
echo "默认模型: $DEFAULT_MODEL"
echo "使用优化版本: $USE_OPTIMIZED"

# 选择Dockerfile
if [ "$USE_OPTIMIZED" = true ]; then
    DOCKERFILE="dockerfile.optimized"
    echo "使用优化版本Dockerfile: $DOCKERFILE"
else
    DOCKERFILE="dockerfile"
    echo "使用标准版本Dockerfile: $DOCKERFILE"
fi

# 构建镜像
docker build \
    --file "$DOCKERFILE" \
    --build-arg DEFAULT_MODEL="$DEFAULT_MODEL" \
    --tag "$IMAGE_NAME:$TAG" \
    .

echo "镜像构建完成: $IMAGE_NAME:$TAG"

# 显示镜像信息
echo "镜像信息:"
docker images "$IMAGE_NAME:$TAG" 