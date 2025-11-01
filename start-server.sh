#!/bin/bash

# Lab Management System - Server Startup Script
# এই script টি backend server সহজে start করার জন্য

echo "========================================"
echo "Lab Management System - Starting Server"
echo "========================================"
echo ""

# Backend directory তে যান
cd "$(dirname "$0")/lab_management_backend"

# Check if .env file exists
if [ ! -f .env ]; then
    echo "⚠️  .env file not found. Creating from .env.example..."
    cp .env.example .env
    echo "✅ .env file created. Please update it with your MySQL credentials."
    echo ""
fi

# Check if node_modules exists
if [ ! -d node_modules ]; then
    echo "📦 Installing dependencies..."
    npm install
    echo ""
fi

# Start the server
echo "🚀 Starting backend server on port 3000..."
echo "📍 Server URL: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop the server"
echo "========================================"
echo ""

npm start

