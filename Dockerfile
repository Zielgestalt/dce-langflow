FROM langflowai/langflow:latest

USER root

# System-Dependencies für Docling + Build-Tools für Kompilierung
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    tesseract-ocr \
    && rm -rf /var/lib/apt/lists/*

# Docling Extension installieren
RUN uv pip install --system 'langflow[docling]'