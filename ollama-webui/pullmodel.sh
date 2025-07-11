#!/usr/bin/env bash

# 设置错误时退出
set -e

echo 'Starting ollama service...'; 
# 启动ollama服务
ollama serve &

# 等待ollama服务启动，使用更高效的检查方式
echo 'Waiting for Ollama service to start...'; 
for i in {1..30}; do
    if curl -s http://localhost:11434 > /dev/null 2>&1; then
        echo 'Ollama service is ready!'
        break
    fi
    if [ $i -eq 30 ]; then
        echo 'Error: Ollama service failed to start within 30 seconds'
        exit 1
    fi
    sleep 1
done

# 检查默认模型是否已存在
DEFAULT_MODEL=${DEFAULT_MODEL:-qwen3:30b-a3b}

if ! ollama list | grep -q "$DEFAULT_MODEL"; then
    echo "Pulling default model: $DEFAULT_MODEL"
    ollama pull $DEFAULT_MODEL
else
    echo "Default model $DEFAULT_MODEL already exists"
fi

echo 'Starting Open WebUI...'; 

# 启动Web UI
./start.sh 


