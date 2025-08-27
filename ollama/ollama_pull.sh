#!/usr/bin/env bash
set -e

# 环境变量配置
DEFAULT_MODEL=${DEFAULT_MODEL:-qwen3:32b}
OLLAMA_HOST=${OLLAMA_HOST:-0.0.0.0:11434}

echo "Starting ollama service on $OLLAMA_HOST..."
ollama serve &

# 等待服务启动
echo "Waiting for Ollama service to start..."
sleep 15
for i in {1..30}; do
    curl -s http://localhost:11434 > /dev/null 2>&1 && break
    [ $i -eq 30 ] && echo "Error: Ollama service failed to start" && exit 1
    sleep 1
done
echo "Ollama service is ready!"

# 检查并拉取模型
if ! ollama list | grep -q "$DEFAULT_MODEL"; then
    echo "Pulling model: $DEFAULT_MODEL"
    ollama pull $DEFAULT_MODEL
else
    echo "Model $DEFAULT_MODEL already exists"
fi
