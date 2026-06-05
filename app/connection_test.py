import requests
import json

# Connection targeting the centralized container name within the shared network
OLLAMA_URL = "http://ollama_backend:11434/api/generate"

payload = {
    "model": "phi4-mini",
    "prompt": "Translate to DE: The central AI engine is fully operational.",
    "stream": False,
    "options": {
        "temperature": 0.3
    }
}

try:
    response = requests.post(OLLAMA_URL, json=payload, timeout=30)
    response.raise_for_status()
    result = response.json()
    print("Backend Response:", result.get("response"))
except requests.exceptions.RequestException as e:
    print(f"Failed to connect to central Ollama service: {e}")

