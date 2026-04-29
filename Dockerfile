FROM ollama/ollama:latest

ENV OLLAMA_MODEL=phi3:mini

RUN <<'EOF'
set -eu
cat > /usr/local/bin/entrypoint.sh <<'SCRIPT'
#!/usr/bin/env sh
set -eu

MODEL="${OLLAMA_MODEL:-phi3:mini}"

ollama serve &
OLLAMA_PID="$!"

echo "Waiting for Ollama to start..."
until ollama ps >/dev/null 2>&1; do
  sleep 1
done

echo "Pulling default model: ${MODEL}"
if ! ollama pull "${MODEL}"; then
  echo "Warning: failed to pull ${MODEL}. You can pull it later with: ollama pull ${MODEL}" >&2
fi

wait "${OLLAMA_PID}"
SCRIPT
chmod +x /usr/local/bin/entrypoint.sh
EOF

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
