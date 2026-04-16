#!/bin/bash
set -e

IMAGE_NAME="pytorch-gpu"

echo "======================================"
echo "🚀 Running training on GPU"
echo "======================================"

docker run --gpus all --rm $IMAGE_NAME

echo ""
echo "======================================"
echo "✅ Finished"
echo "======================================"