# Imagem oficial do n8n
FROM n8nio/n8n:latest

# Fuso horário (afeta nodes de agendamento como o Cron/Schedule Trigger)
ENV GENERIC_TIMEZONE=America/Sao_Paulo \
    TZ=America/Sao_Paulo \
    N8N_PORT=5678 \
    N8N_PROTOCOL=http \
    N8N_HOST=localhost \
    N8N_RUNNERS_ENABLED=true \
    N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true

EXPOSE 5678

# Os dados (workflows, credenciais, chave de criptografia) ficam aqui.
# Monte um volume nesse caminho pra não perder nada ao recriar o container.
VOLUME ["/home/node/.n8n"]
