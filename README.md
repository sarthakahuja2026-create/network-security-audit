# Network Security Audit & Triage Utility

A proactive, automated Bash script for rapid network security baselining, routing audits, and listening socket diagnostics.

## Features

- **Network Architecture Map:** Rapidly identifies local network interfaces, IP address allocation, and the main network gateway.
- **Port/Service Inventory:** Scans all listening TCP and UDP sockets to provide a dynamic inventory of active network services.
- **Vulnerability Triage Logic:** Implements basic logic to flag known dangerous ports (e.g., FTP, Telnet, SMB) against an automated watchlist, providing immediate risk context.
- **DNS Verification:** Confirms domain resolution baseline and outbound path availability.

## The Concept (What is it used for?)

This utility is designed for **rapid, first-response network auditing**. When a system administrator or security analyst needs an immediate baseline of a new environment, they execute this script. 

It answers the critical first questions: *Who am I on this network, who is listening, and is there immediate, high-risk exposure?* It transforms manual reconnaissance into structured, actionable data.

## Foundations
Built on fundamental security and network concepts: Linux systems administration, TCP/IP protocol suite analysis (Layers 3 & 4), and logic-driven vulnerability assessment.
