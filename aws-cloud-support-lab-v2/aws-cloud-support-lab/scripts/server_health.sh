#!/usr/bin/env bash
# Coleta somente informações de leitura para diagnóstico básico.
set -u
echo "=== DATA ==="; date -Is
echo "=== HOST ==="; hostname
echo "=== USUARIO ==="; whoami
echo "=== SO ==="; cat /etc/os-release 2>/dev/null | head
echo "=== UPTIME ==="; uptime
echo "=== MEMORIA ==="; free -h
echo "=== DISCO ==="; df -h
echo "=== BLOCK DEVICES ==="; lsblk
echo "=== TOP CPU ==="; ps aux --sort=-%cpu | head -n 6
echo "=== TOP MEMORIA ==="; ps aux --sort=-%mem | head -n 6
echo "=== PORTAS LISTEN ==="; ss -tulpn 2>/dev/null | head -n 20
