FROM nginx:alpine

LABEL projeto="avaliacaoDevOps" \
      case="Case 5 - Companhia AguaViva" \
      autores="Jefferson Silva e Yago Dias dos Santos"

COPY index.html /usr/share/nginx/html/index.html

# Script que mostra o ID da máquina no rodapé
COPY label.sh /docker-entrypoint.d/40-label.sh
RUN sed -i 's/\r$//' /docker-entrypoint.d/40-label.sh && chmod +x /docker-entrypoint.d/40-label.sh

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1
