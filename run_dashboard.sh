#!/bin/bash

# Sales Data Analysis - Streamlit Dashboard Launcher
# This script launches the interactive web dashboard

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Sales Data Analysis Dashboard${NC}"
echo -e "${BLUE}Streamlit Interactive Dashboard${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if streamlit is installed
if ! command -v streamlit &> /dev/null; then
    echo -e "${RED}❌ Streamlit not installed!${NC}"
    echo "Installing required dependencies..."
    pip install streamlit plotly pandas numpy
    echo ""
fi

# Check if plotly is installed
if ! python -c "import plotly" 2>/dev/null; then
    echo -e "${RED}❌ Plotly not installed!${NC}"
    echo "Installing required dependencies..."
    pip install plotly
    echo ""
fi

echo -e "${GREEN}✅ All dependencies ready${NC}"
echo ""
echo -e "${BLUE}Launching dashboard...${NC}"
echo -e "${BLUE}📱 URL: http://localhost:8501${NC}"
echo -e "${BLUE}Press Ctrl+C to stop server${NC}"
echo ""

# Change to project root and run streamlit
cd "$PROJECT_ROOT"
streamlit run frontend/app.py

echo ""
echo -e "${GREEN}✅ Dashboard stopped${NC}"
