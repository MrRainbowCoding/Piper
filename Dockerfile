 # Use a lightweight Linux base
FROM ubuntu:22.04

# Install curl and necessary dependencies
RUN apt-get update && apt-get install -y curl

# Install WasmEdge (The runtime)
RUN curl -sSf https://githubusercontent.com | bash
ENV PATH="/root/.wasmedge/bin:$PATH"

# Create app directory
WORKDIR /app

# Download the TTS Server WASM binary
RUN curl -LO https://github.com

# Download a voice model (e.g., Piper en_US medium) - Change URL for different voices
RUN curl -LO https://huggingface.co
RUN curl -LO https://huggingface.co.json

# Expose the port (Render/Koyeb expect 8080 or similar)
EXPOSE 8080

# 1. Download your custom voice ONNX and JSON files to the local folder
RUN curl -L -o my_custom_voice.onnx "https://github.com/MrRainbowCoding/jarvisassets/releases/download/Voice/jarvis-high.onnx"
RUN curl -L -o my_custom_voice.onnx.json "https://github.com/MrRainbowCoding/jarvisassets/releases/download/Voice/jarvis-high.onnx.json"

# 2. Update the server command to point to your new local files
CMD ["wasmedge", "--dir", ".:.", "tts-api-server.wasm", \
     "--model-name", "piper", \
     "--model", "my_custom_voice.onnx", \
     "--config", "my_custom_voice.onnx.json", \
     "--port", "8080"]
