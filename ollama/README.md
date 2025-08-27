# Ollama WebUI 镜像优化

## 功能特性

- ✅ 构建时将默认模型打进镜像，启动更快
- ✅ 支持运行时环境变量切换模型
- ✅ 优化的构建过程，减少镜像层数
- ✅ 必要的启动等待保证服务稳定

## 快速开始

### 构建镜像

```bash
# 构建默认模型 (qwen3:32b)
./build.sh

# 构建指定模型
./build.sh llama3.2:3b

# 构建指定模型和镜像名称
./build.sh qwen3:14b my-ollama-webui
```

### 运行容器

```bash
# 使用默认模型
docker run -d -p 11434:11434 -p 3000:3000 ollama-webui:latest

# 运行时切换模型
docker run -d -p 11434:11434 -p 3000:3000 -e DEFAULT_MODEL=llama3.2:3b ollama-webui:latest
```

## 环境变量

| 变量名 | 默认值 | 说明 |
|--------|--------|------|
| `DEFAULT_MODEL` | `qwen3:32b` | 使用的模型名称 |
| `OLLAMA_HOST` | `0.0.0.0:11434` | Ollama 服务地址 |

## 端口

- `11434`: Ollama API
- `3000`: WebUI

## 优化说明

1. **减少镜像层数**: 合并RUN命令，减少Docker层数
2. **预装模型**: 构建时下载默认模型，启动更快
3. **灵活切换**: 运行时可通过环境变量切换模型
4. **稳定启动**: 15秒初始等待 + 30秒服务检查，确保服务稳定启动 