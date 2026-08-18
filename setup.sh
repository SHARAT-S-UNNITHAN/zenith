#!/bin/bash
# ZENITH Quick Start Script
# This script helps verify ZENITH is properly installed and working

set -e

echo "╔════════════════════════════════════════════╗"
echo "║  ZENITH v6.0 - Setup & Verification       ║"
echo "╚════════════════════════════════════════════╝"
echo ""

# Check Python version
echo "[*] Checking Python version..."
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
echo "    ✓ Python $PYTHON_VERSION"

# Check if requirements are installed
echo ""
echo "[*] Checking dependencies..."

# Check colorama
if python3 -c "import colorama" 2>/dev/null; then
    echo "    ✓ colorama installed"
else
    echo "    ✗ colorama not found - installing..."
    pip install -q colorama
    echo "    ✓ colorama installed"
fi

# Check netifaces
if python3 -c "import netifaces" 2>/dev/null; then
    echo "    ✓ netifaces installed"
else
    echo "    ✗ netifaces not found - installing..."
    pip install -q netifaces
    echo "    ✓ netifaces installed"
fi

# Verify ZENITH script
echo ""
echo "[*] Verifying ZENITH script..."
if [ -f "zenith.py" ]; then
    if python3 -m py_compile zenith.py 2>/dev/null; then
        echo "    ✓ Script syntax valid"
    else
        echo "    ✗ Script has syntax errors"
        exit 1
    fi
else
    echo "    ✗ zenith.py not found"
    exit 1
fi

# Create logs directory
echo ""
echo "[*] Setting up directories..."
mkdir -p zenith_logs
echo "    ✓ Log directory ready"

# Set permissions
chmod +x zenith.py
echo "    ✓ Script executable"

# Show network interfaces
echo ""
echo "[*] Available network interfaces:"
python3 << 'EOF'
try:
    import netifaces
    for iface in netifaces.interfaces():
        addrs = netifaces.ifaddresses(iface)
        if netifaces.AF_INET in addrs:
            for addr in addrs[netifaces.AF_INET]:
                ip = addr['addr']
                if ip != '127.0.0.1':
                    print(f"    • {iface}: {ip}")
except:
    print("    • Unable to detect interfaces")
EOF

# Summary
echo ""
echo "╔════════════════════════════════════════════╗"
echo "║  ✓ ZENITH is ready to use!                ║"
echo "╚════════════════════════════════════════════╝"
echo ""
echo "Quick start:"
echo "  python3 zenith.py"
echo ""
echo "Documentation:"
echo "  • ZENITH_PROFESSIONAL.md - Full guide"
echo "  • README.md - Basic info"
echo ""
echo "Happy hacking! 🔓"
echo ""
