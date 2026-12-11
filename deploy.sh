#!/bin/bash

set -e

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
STARTER_DIR="$ROOT_DIR/llm-gateway-starter"
SERVER_DIR="$ROOT_DIR/llm-server"

# ==============================
# 配置
# ==============================
VERSION=$(mvn -N -f "$ROOT_DIR/pom.xml" help:evaluate -Dexpression=project.version -q -DforceStdout)
JAR_NAME="llm-server-${VERSION}.jar"

REMOTE_USER="treasure"
REMOTE_HOST="124.222.46.122"
REMOTE_DIR="/opt/llm-gateway"
SERVICE_NAME="llm-gateway"

echo "========== 1. 发布 llm-gateway-starter ${VERSION} =========="

mvn -f "$STARTER_DIR/pom.xml" clean deploy -DskipTests

echo "========== 2. 打包 llm-server ${VERSION} =========="

mvn -f "$SERVER_DIR/pom.xml" clean package -DskipTests

echo "========== 3. 上传 Jar =========="

scp "$SERVER_DIR/target/$JAR_NAME" \
    "$REMOTE_USER@$REMOTE_HOST:$REMOTE_DIR/llm-gateway.jar"

echo "========== 4. 重启服务 =========="

ssh "$REMOTE_USER@$REMOTE_HOST" \
    "sudo systemctl restart $SERVICE_NAME && sudo systemctl is-active $SERVICE_NAME"

echo "========== 发布完成 =========="
