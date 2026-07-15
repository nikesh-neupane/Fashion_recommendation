#!/bin/bash
# PixelCloset VSCode Quick Commands
# Copy & paste these commands in VSCode terminal or your shell

# ====================================================================
# 🚀 QUICK START
# ====================================================================

# Open the workspace
code pixelcloset.code-workspace

# ====================================================================
# 🐳 DOCKER COMMANDS
# ====================================================================

# Start all services
docker compose up -d

# Stop all services
docker compose down

# View live logs
docker compose logs backend -f      # Backend logs
docker compose logs frontend -f     # Frontend logs
docker compose logs db -f           # Database logs

# Check status
docker compose ps

# Rebuild all images
docker compose build

# View specific container status
docker ps -a | grep capstone

# ====================================================================
# 🔍 DATABASE COMMANDS
# ====================================================================

# Connect to PostgreSQL
docker compose exec db psql -U outfit_user -d outfit_db

# List tables
docker compose exec db psql -U outfit_user -d outfit_db -c "\dt"

# Check embeddings count
docker compose exec db psql -U outfit_user -d outfit_db -c "SELECT COUNT(*) FROM embeddings;"

# ====================================================================
# 🌐 BROWSER ACCESS
# ====================================================================

# Open combined dashboard (all-in-one)
start http://localhost:8080/combined.html

# Open frontend
start http://localhost:3000

# Open backend API docs
start http://localhost:8000/docs

# Open backend redoc (alternative docs)
start http://localhost:8000/redoc

# ====================================================================
# 🛠️ API COMMANDS
# ====================================================================

# Check configuration
curl http://localhost:8000/api/config

# Check seed status
curl http://localhost:8000/api/seed/status

# Seed database (load embeddings from CSV)
curl -X POST http://localhost:8000/api/seed

# ====================================================================
# 📦 DEPENDENCY MANAGEMENT
# ====================================================================

# Install backend dependencies
cd backend && pip install -r requirements.txt

# Install frontend dependencies
cd frontend && npm install

# Update backend packages
cd backend && pip install -U -r requirements.txt

# Update frontend packages
cd frontend && npm update

# ====================================================================
# 🧪 TESTING
# ====================================================================

# Run backend tests
docker compose exec backend pytest

# Run backend tests with coverage
docker compose exec backend pytest --cov

# Run frontend tests
docker compose exec frontend npm test

# ====================================================================
# 📊 MONITORING
# ====================================================================

# Docker resource usage
docker stats

# Docker disk usage
docker system df

# Show all docker containers (including stopped)
docker ps -a

# Show all docker images
docker images

# ====================================================================
# 🧹 CLEANUP
# ====================================================================

# Remove stopped containers
docker container prune -f

# Remove dangling images
docker image prune -f

# Remove all unused data (careful!)
docker system prune -a -f

# Clear docker build cache
docker builder prune -f

# ====================================================================
# 🔧 DEBUGGING
# ====================================================================

# View backend container logs
docker compose logs backend --tail=100

# Follow backend logs
docker compose logs backend -f

# View specific error in logs
docker compose logs backend | grep -i error

# Inspect backend container
docker compose exec backend bash

# Inspect frontend container
docker compose exec frontend sh

# Check network connectivity
docker compose exec backend ping frontend

# ====================================================================
# 📁 FILE OPERATIONS
# ====================================================================

# Copy file from container to host
docker compose cp capstone_project-backend-1:/app/app/main.py ./main.py

# Copy file from host to container
docker compose cp ./local-file.py capstone_project-backend-1:/app/app/

# View file in container
docker compose exec backend cat /app/app/main.py

# ====================================================================
# 🚨 EMERGENCY RECOVERY
# ====================================================================

# Force restart all services
docker compose restart

# Complete reset (remove volumes)
docker compose down -v

# Rebuild and restart
docker compose down && docker compose build && docker compose up -d

# Remove specific container and restart
docker compose rm -f backend
docker compose up -d backend

# ====================================================================
# 💻 VSCode COMMANDS (Ctrl+Shift+P)
# ====================================================================

# These can be typed in VSCode Command Palette (Ctrl+Shift+P)

Docker: Start All Services
Docker: Stop All Services
Docker: View Logs - Backend
Docker: View Logs - Frontend
Docker: View Logs - Database
Docker: Build Backend
Docker: Build Frontend
Docker: Rebuild All

Backend: Install Dependencies
Frontend: Install Dependencies

Database: Check Status
API: Seed Database
API: Check Seed Status

API: Open API Docs
Frontend: Open Browser
Combined: Open Dashboard

Python: Debug FastAPI
Python: Select Interpreter

# ====================================================================
# ⌨️ VSCode KEYBOARD SHORTCUTS
# ====================================================================

Ctrl+Shift+P           Command Palette (run any command)
F5                     Start Debugging
Shift+F5               Stop Debugging
Ctrl+J                 Toggle Terminal
Ctrl+`                 New Terminal
Ctrl+Shift+E           Explorer (file browser)
Ctrl+Shift+D           Debug Panel
Ctrl+Shift+X           Extensions
Ctrl+Shift+G           Source Control (Git)
Ctrl+K Ctrl+0          Fold All
Ctrl+K Ctrl+J          Unfold All
Ctrl+/                 Toggle Comment
Alt+Up/Down            Move Line Up/Down
Shift+Alt+Up/Down      Copy Line Up/Down
Ctrl+Alt+R             REST Client: Send Request

# ====================================================================
# 📝 NOTES
# ====================================================================

# Default Database Credentials:
# User: outfit_user
# Password: outfit_pass
# Database: outfit_db
# Host: localhost:5432

# Services & Ports:
# Backend:    http://localhost:8000
# Frontend:   http://localhost:3000
# Database:   localhost:5432
# Dashboard:  http://localhost:8080/combined.html

# API Endpoints:
# GET /api/config                (Configuration)
# GET /api/seed/status           (Check seed status)
# POST /api/seed                 (Seed database)
# POST /api/recommend            (Get recommendations)
# POST /api/embeddings           (Add new embedding)

# ====================================================================
# 🎯 COMMON WORKFLOWS
# ====================================================================

# Workflow 1: Start everything fresh
docker compose down -v
docker compose up -d
# Wait 30 seconds for model loading
curl http://localhost:8000/api/config

# Workflow 2: Debug backend
# 1. Open backend/app/main.py
# 2. Click left margin to set breakpoint
# 3. F5 → Select Python: Backend FastAPI
# 4. Navigate to http://localhost:8000/api/config
# 5. Breakpoint will pause execution

# Workflow 3: Test API with REST Client
# 1. Open .vscode/test-api.http
# 2. Find endpoint
# 3. Click "Send Request"
# 4. View response

# Workflow 4: Check logs while developing
docker compose logs backend -f

# Workflow 5: Rebuild after major changes
docker compose down
docker compose build
docker compose up -d

# ====================================================================
# 📚 DOCUMENTATION FILES
# ====================================================================

# Main documentation files:
# VSCODE_READY.md                 - Overview (read first)
# .vscode/GETTING_STARTED.md      - Quick start guide
# .vscode/VSCODE_SETUP.md         - Detailed setup
# README.md                       - Project overview

# ====================================================================
