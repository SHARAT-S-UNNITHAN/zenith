# ZENITH Example Reverse Shells

This directory contains example reverse shell scripts that are compatible with the ZENITH shell handler.

## Available Scripts

| File | Language | Platform |
|------|----------|----------|
| `reverse_shell.php` | PHP | Linux/Windows |
| `reverse_shell.py` | Python | Cross-platform |
| `reverse_shell.sh` | Bash | Linux/macOS |
| `reverse_shell.ps1` | PowerShell | Windows |

## Usage

1. **Edit the script**: Replace `YOUR_IP_HERE` with your ZENITH listener IP
2. **Deploy**: Upload/execute the script on the target
3. **Catch**: ZENITH will automatically handle the connection

## Example

```bash
# On attacker machine
python3 zenith.py
# Select option 1 (Listener Mode)
# Port: 4444

# On target machine
bash reverse_shell.sh

Customization

Modify the $ip and $port variables to match your setup:
php

$ip = '10.10.14.1';    # Your ZENITH IP
$port = 4444;          # Your listening port

text


---

## 🚀 **Quick Setup Script**

Save this as `setup_zenith.sh` and run it:

```bash
#!/bin/bash
# Quick setup script for ZENITH

echo "🚀 Setting up ZENITH..."

# Create directory structure
mkdir -p zenith/{zenith_logs,examples}
cd zenith

# Create files
cat > zenith.py << 'EOF'
# (Paste the complete zenith.py code here)
EOF

cat > README.md << 'EOF'
# (Paste the README.md content here)
EOF

cat > LICENSE << 'EOF'
# (Paste the LICENSE content here)
EOF

cat > requirements.txt << 'EOF'
colorama>=0.4.6
EOF

cat > setup.py << 'EOF'
# (Paste the setup.py content here)
EOF

cat > .gitignore << 'EOF'
# (Paste the .gitignore content here)
EOF

# Create example files
cd examples

cat > reverse_shell.php << 'EOF'
# (Paste the reverse_shell.php content here)
EOF

cat > reverse_shell.py << 'EOF'
# (Paste the reverse_shell.py content here)
EOF

cat > reverse_shell.sh << 'EOF'
# (Paste the reverse_shell.sh content here)
EOF

cat > reverse_shell.ps1 << 'EOF'
# (Paste the reverse_shell.ps1 content here)
EOF

cat > README.md << 'EOF'
# (Paste the examples/README.md content here)
EOF

cd ..

echo "✅ ZENITH setup complete!"
echo ""
echo "📁 Project Structure:"
tree . 2>/dev/null || ls -R

echo ""
echo "📝 Next steps:"
echo "1. Install dependencies: pip install -r requirements.txt"
echo "2. Make executable: chmod +x zenith.py"
echo "3. Run: python3 zenith.py"