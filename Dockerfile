FROM ollama/ollama:latest

WORKDIR /app

RUN echo '#!/usr/bin/env sh\n\
    set -e\n\
    ollama serve &\n\
    until ollama ps >/dev/null 2>&1; do\n\
    echo "Aguardando .."\n\
    sleep 1\n\
    done\n\
    echo "Baixando modelo"\n\
    ollama pull phi3:mini || true\n\
    wait\n' > /usr/local/bin/entrypoint.sh \
    && chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
