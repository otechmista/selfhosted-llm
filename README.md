# Selfhosted LLM

Este projeto fornece uma solução simples e pronta para rodar modelos de linguagem (LLMs) localmente utilizando [Ollama](https://ollama.com/) e [Open WebUI](https://github.com/open-webui/open-webui). Ele utiliza Docker e Docker Compose para facilitar a instalação, gerenciamento e uso dos serviços, permitindo que você tenha uma interface web para interagir com modelos como o Phi-3 Mini, tudo hospedado em sua própria máquina.

## Visão Geral

- **Ollama**: Plataforma para rodar e gerenciar modelos de linguagem localmente.
- **Open WebUI**: Interface web amigável para interagir com o Ollama.
- **Docker Compose**: Orquestração dos serviços, facilitando o deploy e gerenciamento.

## Como Usar

### Pré-requisitos

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Passos para iniciar

1. **Clone o repositório:**

   ```sh
   git clone https://github.com/otechmista/selfhosted-llm.git
   cd selfhosted-llm
   ```

2. **Suba os serviços:**

   ```sh
   make up
   ```

   Ou, alternativamente:

   ```sh
   docker-compose up -d --build
   ```

3. **Acesse a interface web:**

   Abra seu navegador e acesse: [http://localhost:3000](http://localhost:3000)

   O modelo `phi3:mini` será baixado automaticamente no primeiro uso.

### Comandos úteis

- **Parar os serviços:**

  ```sh
  make down
  ```

- **Ver logs:**

  ```sh
  make logs
  ```

- **Limpar recursos não utilizados:**

  ```sh
  make clean
  ```

## Habilitando GPU

Para utilizar aceleração via GPU (NVIDIA), siga os passos abaixo:

1. Instale o [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html) em seu sistema.

2. Descomente as linhas relacionadas à GPU no arquivo `compose.yml`:

   ```yaml
   # environment:
   #   - NVIDIA_VISIBLE_DEVICES=all
   #   - NVIDIA_DRIVER_CAPABILITIES=compute,utility
   # deploy:
   #   resources:
   #     reservations:
   #       devices:
   #         - driver: nvidia
   #           count: all
   #           capabilities: [gpu]
   ```

3. Suba novamente os serviços:

   ```sh
   make down
   make up
   ```

> **Observação:** O suporte à GPU depende do seu hardware e drivers instalados.

## Licença

Este projeto está sob a [Licença MIT modificada](https://github.com/otechmista/selfhosted-llm/blob/main/LICENSE) para fins de documentação e estudo.

## Referências

- [Ollama](https://ollama.com/)
- [Open WebUI](https://github.com/open-webui/open-webui)
- [Docker](https://www.docker.com/)
- [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)
