#!/bin/bash
# =================================================================
# Script Name:   network_audit.sh
# Description:   Automated Local Network Security & Routing Audit
# Author:        Sarthak Ahuja
# =================================================================

clear
echo "=========================================================="
echo "          STARTING NETWORK SECURITY AUDIT                 "
echo "=========================================================="
echo "Timestamp: $(date)"
echo ""

# 1. Audit Network Interfaces and Local IP Architecture
echo "[*] Step 1: Analyzing Network Interfaces & IP Routes..."
if command -v ip &> /dev/null; then
    echo "Active Routing Table:"
    ip route show | sed 's/^/  /'
else
    echo "Active Routing Table (Legacy):"
    route -n | sed 's/^/  /'
fi
echo "----------------------------------------------------------"

# 2. Audit Open Ports and Active Listening Sockets
echo "[*] Step 2: Scanning for Open Ports & Listening Services..."
echo "Checking active TCP/UDP listening sockets:"
if command -v ss &> /dev/null; then
    # Displays listening numeric ports with process names if run with privileges
    ss -tunlp | sed 's/^/  /'
else
    netstat -tuln | sed 's/^/  /'
fi
echo "----------------------------------------------------------"

# 3. Verify DNS Resolution and Network Connectivity Baseline
echo "[*] Step 3: Testing DNS Resolution & External Gateway..."
TARGET_HOST="google.com"
echo "Resolving paths for $TARGET_HOST..."
if command -v host &> /dev/null; then
    host $TARGET_HOST | sed 's/^/  /'
elif command -v nslookup &> /dev/null; then
    nslookup $TARGET_HOST | sed 's/^/  /'
else
    echo "  DNS tools (host/nslookup) not found. Skipping resolution check."
fi

echo ""
echo "=========================================================="
echo "          NETWORK AUDIT ANALYSIS COMPLETE                 "
echo "=========================================================="
