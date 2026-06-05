#!/bin/bash

# Step 1: Create the shared external Docker network
docker network create ollama_network

# Step 2: Navigate to your project directory and build/start the container
cd /ollama_backend
docker compose up -d --build

# Step 3: Command Ollama to download and initialize the phi4-mini model
docker exec -it ollama_backend ollama run phi4-mini "Sign in verification"

