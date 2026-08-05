#!/bin/bash

# VPS Deployment Script for AI Pharmacy Assistant
# Run this on your VPS

set -e

echo "🚀 Deploying AI Pharmacy Assistant..."

# Pull latest changes
echo "📥 Pulling latest changes..."
git pull origin master

# Build and start with Docker
echo "🐳 Building Docker image..."
docker compose down
docker compose build --no-cache
docker compose up -d

# Wait for health check
echo "⏳ Waiting for application to start..."
sleep 10

# Check if running
if docker compose ps | grep -q "Up"; then
    echo "✅ Deployment successful!"
    echo "🌐 App running at: http://localhost:3000"
else
    echo "❌ Deployment failed!"
    docker compose logs
    exit 1
fi
