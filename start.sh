#!/bin/bash

ollama serve &

sleep 10

cd /app/open-webui
python3 -m open_webui --host 0.0.0.0 --port 3000 &

cd /app/ComfyUI
python3 main.py --listen 0.0.0.0 --port 8188 &

echo "✅ Ready!"
echo "  - Ollama: port 11434"
echo "  - Open WebUI: port 3000"
echo "  - ComfyUI: port 8188"
echo "Keeping container alive..."

wait
