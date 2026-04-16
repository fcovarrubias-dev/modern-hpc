#!/bin/bash
set -e

IMAGE_NAME="pytorch-gpu"

echo "======================================"
echo "📊 GPU Benchmark"
echo "======================================"

echo "⏱ Running training with timing..."

time docker run --gpus all --rm $IMAGE_NAME

echo ""
echo "📈 GPU usage during run:"
nvidia-smi

echo ""
echo "✅ Benchmark done"