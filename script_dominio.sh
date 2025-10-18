#!/usr/bin/env bash
printf "Dominio: "
read dominio
[ -z "$dominio" ] && { echo "No has puesto dominio"; exit 1; }
ip=$(dig +short A "$dominio" | sed -n '1p')
[ -z "$ip" ] && ip=$(dig +short AAAA "$dominio" | sed -n '1p')
echo "Host/IP: ${ip:-No encontrado}"
for proto in http https; do
  s=$(curl -sI --max-time 5 "$proto://$dominio" 2>/dev/null | awk '/^Server:/ {print; exit}')
  [ -n "$s" ] && echo "Servicio web y versión ($proto): $s"
done
