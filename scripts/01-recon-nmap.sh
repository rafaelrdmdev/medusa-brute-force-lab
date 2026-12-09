#!/usr/bin/env bash
# ---------------------------------------------------------------
# 01 - Reconhecimento com Nmap
# Descobre quais serviços estão abertos no alvo (Metasploitable 2)
# antes de tentar qualquer ataque de força bruta.
#
# Uso:  ./01-recon-nmap.sh 10.0.0.20
#       (troque o IP pelo IP da sua VM Metasploitable 2)
# ---------------------------------------------------------------
set -euo pipefail

ALVO="${1:-}"
if [ -z "$ALVO" ]; then
  echo "Uso: $0 <IP-do-alvo>"
  echo "Ex.: $0 10.0.0.20"
  exit 1
fi

echo "[*] Varredura rápida de portas em $ALVO ..."
# -sV  => tenta descobrir o nome e a versão de cada serviço
# -p-  => varre todas as 65535 portas (demora mais, mas é completo)
nmap -sV -p- "$ALVO" -oN "nmap-$ALVO.txt"

echo
echo "[*] Resultado salvo em nmap-$ALVO.txt"
echo "[*] Procure por: 21/ftp, 80/http, 139/microsoft-ds e 445/microsoft-ds (SMB)"
