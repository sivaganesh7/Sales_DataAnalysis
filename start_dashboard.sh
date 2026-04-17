#!/bin/bash
# Start the Streamlit Dashboard

set -e

cd "$(dirname "$0")/.."

echo "🚀 Starting Sales Data Analysis Dashboard..."

# Activate virtual environment if it exists
if [ -f ".venv/bin/activate" ]; then
    source .venv/bin/activate
    echo "✅ Virtual environment activated"
fi

# Install dependencies if needed
echo "📦 Checking and installing dependencies..."
python -m pip install -q streamlit plotly pandas numpy --upgrade 2>/dev/null || true

# Start Streamlit
echo "🎯 Launching dashboard on http://localhost:8501"
echo "📊 Press Ctrl+C to stop the server"
echo ""

python -m streamlit run frontend/app.py \
    --server.port=8501 \
    --server.headless=false \
    --logger.level=info \
    --client.showErrorDetails=true
