# Minimal RAG PDF Question Answering System

A minimal Retrieval-Augmented Generation (RAG) system that ingests a PDF, uses a vector store for retrieval, and answers questions based on the document content.

## Features

- PDF text extraction and chunking
- Vector embeddings with sentence-transformers
- Vector storage with FAISS
- Retrieval-based question answering
- OpenAI gpt-4o-mini for generation
- FastAPI backend
- React frontend
- Docker containerization
- Google Cloud Run deployment

## Project Structure

```
.
├── backend/              # FastAPI backend
│   ├── pdf_processor.py  # PDF extraction and chunking
│   ├── vector_store.py   # Vector store implementation
│   ├── rag_system.py     # RAG implementation
│   ├── main.py           # FastAPI application
│   └── __init__.py       # Python package initialization
├── frontend/             # React frontend
│   ├── src/              # React source code
│   ├── public/           # Static files
│   └── package.json      # Node.js dependencies
├── data/                 # PDF storage
│   └── vw.pdf            # Sample PDF
├── Dockerfile            # Container definition for both frontend & backend
├── docker-compose.yml    # Local Docker configuration
├── cloudbuild.yaml       # Google Cloud Run deployment configuration
├── requirements.txt      # Python dependencies
└── README.md             # This file
```

## Prerequisites

- Python 3.11+
- Node.js 16+
- Docker and Docker Compose
- OpenAI API key

## Environment Variables

Create a `.env` file in the root directory with the following variables:

```
OPENAI_API_KEY=your_openai_api_key
MODEL_NAME=gpt-4o-mini
EMBEDDING_MODEL=text-embedding-3-small
PDF_PATH=./data/your-document.pdf
```

## Local Development

### 1. Build the React frontend

```bash
# Go to the frontend directory
cd frontend

# Install dependencies
npm install

# Build the frontend
npm run build

# Return to project root
cd ..
```

### 2. Run the backend server

```bash
# Install Python dependencies
pip install -r requirements.txt
pip install python-dotenv

# Run the FastAPI server from project root
PYTHONPATH=. python -m uvicorn backend.api.main:app --reload --port 8080
```

The complete application will be available at http://localhost:8080, with the backend serving both the API and the pre-built React frontend.

## Running with Docker

The application uses a single Docker container that includes both the frontend and backend.

```bash
# Build and run with docker-compose
docker-compose up -d
```

The application will be available at http://localhost:8080.

## Deployment to Google Cloud Run

1. Install the Google Cloud SDK
2. Authenticate with Google Cloud: `gcloud auth login`
3. Set your project ID: `gcloud config set project YOUR_PROJECT_ID`
4. Deploy using Cloud Build:

```bash
gcloud builds submit --config=cloudbuild.yaml --substitutions=_OPENAI_API_KEY=your_openai_api_key
```

## Technologies Used

- **Backend**:
  - FastAPI - Web framework
  - PyPDF2 - PDF text extraction
  - FAISS - Vector storage and similarity search
  - OpenAI gpt-4o-mini - Text generation

- **Frontend**:
  - React - UI library
  - Bootstrap - Styling
  - Axios - HTTP client

- **Deployment**:
  - Docker - Containerization
  - Google Cloud Run - Serverless deployment
