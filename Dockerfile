# syntax=docker/dockerfile:1

# Frontend build stage
FROM node:18-alpine AS frontend-build

WORKDIR /app/frontend
# Copy package files first to leverage Docker cache
COPY frontend/package*.json ./
RUN npm ci --silent
COPY frontend/ ./
RUN npm run build

# Backend stage
FROM python:3.9-slim

WORKDIR /app

# Install required dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Create required directories
RUN mkdir -p /app/data /app/vector_db /app/backend /app/frontend/build

# Copy backend code
COPY backend/ /app/backend/

# Copy data files (PDF documents)
COPY data/ /app/data/

# Copy frontend build from the first stage
COPY --from=frontend-build /app/frontend/build /app/frontend/build

# Set environment variables
ENV PYTHONPATH=/app
ENV PORT=8080
ENV PYTHONUNBUFFERED=1

# Expose the application port
EXPOSE 8080

# Command to run the application
CMD ["python", "-m", "uvicorn", "backend.api.main:app", "--host", "0.0.0.0", "--port", "8080"] 