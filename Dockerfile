FROM langflowai/langflow:latest

# System-Dependencies für Docling (OCR, PDF-Verarbeitung)
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 \
    libglib2.0-0 \
    tesseract-ocr \
    && rm -rf /var/lib/apt/lists/*

# Docling Extension installieren
RUN uv pip install --system 'langflow[docling]'