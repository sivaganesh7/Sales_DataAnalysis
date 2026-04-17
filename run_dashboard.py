#!/usr/bin/env python
"""
Sales Data Analysis - Streamlit Dashboard Launcher
Cross-platform launcher script that works on Windows, Mac, and Linux
"""

import subprocess
import sys
import os

def main():
    print("\n" + "="*50)
    print("Sales Data Analysis Dashboard")
    print("Streamlit Interactive Dashboard")
    print("="*50 + "\n")
    
    # Check Python version
    if sys.version_info < (3, 7):
        print("❌ Python 3.7+ required!")
        sys.exit(1)
    
    # Check if streamlit is installed
    try:
        import streamlit
        print("✅ Streamlit found")
    except ImportError:
        print("❌ Streamlit not installed!")
        print("Installing required dependencies...")
        subprocess.check_call([sys.executable, "-m", "pip", "install", "streamlit", "plotly", "pandas", "numpy"])
    
    # Check if plotly is installed
    try:
        import plotly
        print("✅ Plotly found")
    except ImportError:
        print("❌ Plotly not installed!")
        print("Installing required dependencies...")
        subprocess.check_call([sys.executable, "-m", "pip", "install", "plotly"])
    
    print("\n✅ All dependencies ready\n")
    print("Launching dashboard...")
    print("📱 URL: http://localhost:8501")
    print("Press Ctrl+C to stop server\n")
    
    # Get the directory where this script is located
    script_dir = os.path.dirname(os.path.abspath(__file__))
    app_file = os.path.join(script_dir, "app.py")
    
    # Run streamlit
    try:
        subprocess.run([sys.executable, "-m", "streamlit", "run", app_file], check=False)
    except KeyboardInterrupt:
        print("\n\n✅ Dashboard stopped")
    except Exception as e:
        print(f"\n❌ Error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
