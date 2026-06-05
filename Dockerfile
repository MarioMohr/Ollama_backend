FROM ollama/ollama:latest

# Set working directory for any auxiliary app tools
WORKDIR /ollama_backend/app

# Copy scripts into the container space
COPY ./app /ollama_backend/app

