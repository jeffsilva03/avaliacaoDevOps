#!/bin/sh
# Coloca o ID da máquina no rodapé (só nas máquinas do Auto Scaling)
ARQ=/usr/share/nginx/html/index.html
if [ -n "$INSTANCE_ID" ] && ! grep -q "$INSTANCE_ID" "$ARQ"; then
  sed -i "s/const INSTANCE_LABEL = \"/const INSTANCE_LABEL = \"$INSTANCE_ID | /" "$ARQ"
fi
