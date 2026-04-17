"""
Start the Sales Dashboard Frontend
Run this to launch the Streamlit dashboard
"""

import os
import sys
import subprocess

def install_dependencies():
    """Install required dependencies"""
    requirements_file = os.path.join(os.path.dirname(__file__), "requirements.txt")
    print("📦 Installing dependencies...")
    subprocess.check_call([
        sys.executable, "-m", "pip", "install", 
        "--upgrade", "pip", "wheel"
    ])
    subprocess.check_call([
        sys.executable, "-m", "pip", "install", 
        "-r", requirements_file
    ])

def main():
    """Main entry point"""
    print("\n" + "="*60)
    print("🚀 Sales Data Analysis Dashboard")
    print("="*60)
    
    # Install dependencies
    try:
        install_dependencies()
    except Exception as e:
        print(f"⚠️ Warning: Could not install all dependencies: {e}")
        print("Attempting to run anyway...")
    
    print("\n📊 Starting Streamlit Dashboard...")
    print("🌐 URL: http://localhost:8501")
    print("🛑 Press Ctrl+C to stop\n")
    
    # Get app.py path
    app_path = os.path.join(os.path.dirname(__file__), "app.py")
    
    # Run streamlit
    subprocess.run([
        sys.executable, "-m", "streamlit", "run",
        app_path,
        "--server.port=8501",
        "--server.headless=false"
    ])

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n✅ Dashboard stopped")
        sys.exit(0)
    except Exception as e:
        print(f"\n❌ Error: {e}")
        sys.exit(1)
