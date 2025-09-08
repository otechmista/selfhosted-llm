# Selfhosted LLM com Ollama e Open WebUI

Este projeto permite rodar modelos de linguagem localmente utilizando o [Ollama](https://ollama.com/) e uma interface gráfica amigável via [Open WebUI](https://github.com/open-webui/open-webui).

## Funcionalidades

- **Ollama**: Servidor para rodar modelos LLM localmente.
- **Open WebUI**: Interface web para interagir com o Ollama.
- **Modelo padrão**: `phi3:mini` é baixado automaticamente ao iniciar o container.
- **Persistência**: Dados e modelos são mantidos em volumes Docker.

## Como usar

### Pré-requisitos

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

### Subindo o projeto

```sh
make up
```

Acesse a interface web em [http://localhost:3000](http://localhost:3000).

### Parando o projeto

```sh
make down
```

### Limpando recursos

```sh
make clean
```

## Estrutura dos containers

- **ollama**: Expõe a porta `11434`, responsável por servir o modelo LLM.
- **openwebui**: Expõe a porta `3000`, interface web conectada ao Ollama.

## Configurações

- O modelo padrão é `phi3:mini`, mas pode ser alterado editando a variável `MODEL` no arquivo `compose.yml`.
- Recursos como número de threads e histórico podem ser ajustados via variáveis de ambiente.

## Personalização

Para usar outro modelo, altere a linha:

```yml
MODEL=phi3:mini
```

no arquivo `compose.yml` para o modelo desejado, por exemplo `llama2:7b`.

## Observações

- O projeto está pronto para uso em CPU. Para usar GPU, descomente as linhas relacionadas à NVIDIA no `compose.yml`.
- Os volumes garantem que os dados e modelos não sejam perdidos ao reiniciar os containers.

## Licença

Este projeto é distribuído sob a licença MIT.
