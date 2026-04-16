#!/bin/bash
set -e

echo "🔧 Setting up project..."

echo "🔐 Setting executable permissions..."
chmod +x workflows/*.sh
chmod +x scripts/*.sh
chmod +x benchmarks/*.sh

echo "🐳 Checking Docker..."
docker --version

echo "🎉 Setup complete!"