#!/bin/bash
# =================================================================
# Script Name:   network_audit.sh
# Description:   Automated Local Network Security, Routing, and
#                Vulnerability Triage Tool
# Author:        Sarthak Ahuja
# =================================================================

clear
echo "=========================================================="
echo "      STARTING COMPREHENSIVE NETWORK SECURITY AUDIT       "
echo "=========================================================="
echo "Timestamp: $(date)"
echo ""

# DEFINE SIMPLE WATCHLIST OF DANGEROUS PORTS (Triage Logic)
# 21 (FTP), 23 (Telnet), 139/445 (SMB), 3389 (RDP)
WATCHLIST=" 21 | 23 | 139 | 445 | 3389 "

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
    # Capturing output for triage
    OPEN_PORTS=$(ss -tunlp | grep 'LISTEN')
    echo "$OPEN_PORTS" | sed 's/^/  /'
else
    OPEN_PORTS=$(netstat -tuln | grep 'LISTEN')
    echo "$OPEN_PORTS" | sed 's/^/  /'
fi
echo "----------------------------------------------------------"

# 3. Step 3: Verify DNS Resolution Baseline
echo "[*] Step 3: Testing DNS Resolution..."
TARGET_HOST="google.com"
echo "Resolving $TARGET_HOST..."
if command -v host &> /dev/null; then
    host $TARGET_HOST | sed 's/^/  /'
else
    echo "  DNS tools not found. Skipping resolution check."
fi
echo "----------------------------------------------------------"

# 4. Step 4: Automated Vulnerability Triage (Match Watchlist)
echo "[*] Step 4: Automated Port/Service Vulnerability Triage..."
echo "Checking for known high-risk open ports ($WATCHLIST)..."

# Filter open ports against the watchlist
TRIAGE_RESULTS=$(echo "$OPEN_PORTS" | grep -E "$WATCHLIST")

if [ -z "$TRIAGE_RESULTS" ]; then
    echo "  [OK] No ports on high-risk watchlist are currently listening."
else
    echo "  [ALERT] The following high-risk services are active:"
    echo "$TRIAGE_RESULTS" | sed 's/^/  /'
    echo "  [Recommendation]: Immediately audit firewall rules and access lists."
fi

echo ""
echo "=========================================================="
echo "          COMPREHENSIVE AUDIT COMPLETE                    "
echo "=========================================================="
