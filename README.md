# Laravel com FrankenPHP e PostgreSQL

Esta é uma stack Docker para rodar aplicações Laravel usando FrankenPHP como servidor web e PostgreSQL como banco de dados, com Traefik como proxy reverso.

## Componentes

- **Laravel**: Framework PHP para desenvolvimento web
- **FrankenPHP**: Servidor web e engine PHP de alta performance da equipe da Caddy
- **PostgreSQL**: Banco de dados relacional
- **Traefik**: Proxy reverso para roteamento de requisições

## Pré-requisitos

- Docker
- Docker Compose
- Traefik rodando em sua infraestrutura (com rede `traefik-public` configurada)

## Configuração

1. Copie o arquivo `.env.example` para `.env`:

   ```bash
   cp .env.example .env
   ```

2. Atualize as variáveis de ambiente no arquivo `.env` conforme necessário

3. Se estiver usando um domínio diferente, atualize a variável `DOMAIN` no arquivo `.env`

## Como usar

1. Suba os serviços:

   ```bash
   docker-compose up -d
   ```

2. Instale as dependências do Laravel (executando composer dentro do container):

   ```bash
   docker-compose exec app composer install
   ```

3. Gere a chave da aplicação:

   ```bash
   docker-compose exec app php artisan key:generate
   ```

4. Execute as migrações do banco de dados:

   ```bash
   docker-compose exec app php artisan migrate
   ```

5. Acesse sua aplicação Laravel no domínio configurado (padrão: https://laravel.localhost)

## Estrutura de arquivos

- `docker-compose.yml`: Configuração dos serviços Docker
- `Dockerfile`: Imagem FrankenPHP para aplicação Laravel
- `Dockerfile.php`: Imagem PHP-FPM adicional (se necessário)
- `frankenphp/Caddyfile`: Configuração do servidor web FrankenPHP
- `.env`: Variáveis de ambiente para configuração

## Configuração do Traefik

Este setup assume que você tem uma rede externa chamada `traefik-public` configurada no seu ambiente Docker. As labels do Traefik no docker-compose.yml configuram automaticamente o roteamento para o domínio especificado na variável `DOMAIN`.

## Personalização

- Para alterar as extensões PHP instaladas, edite o `Dockerfile`
- Para alterar as configurações do servidor web, edite o `frankenphp/Caddyfile`
- Para alterar as configurações do banco de dados, edite o `.env` e o `docker-compose.yml`
