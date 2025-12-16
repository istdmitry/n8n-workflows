FROM n8nio/n8n:latest

USER root

# Install system dependencies if required (e.g. for specific python/binary nodes)
# RUN apk add --update --no-cache python3 py3-pip git

USER node

# N8N default port
EXPOSE 5678
