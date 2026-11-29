
#!/bin/bash
set -e

echo "=================================="
echo "       UBUNTU TERMINAL"
echo "=================================="

echo "Ubuntu version:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "Architecture:"
uname -m

echo ""
echo "Starting terminal service..."

# Keep container alive
exec sleep infinity
