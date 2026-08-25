# Projeto CP1/AP1

API REST desenvolvida com Spring Boot, utilizando MySQL para persistência de dados e Swagger/OpenAPI para documentação e testes dos endpoints.

A aplicação está disponível como uma imagem Docker publicada no Docker Hub:
[**Docker Hub: amrals/cp1_microservices1**](https://hub.docker.com/r/amrals/cp1_microservices1)

---

## 🐳 1. Pré-requisitos

Para executar a aplicação utilizando Docker, é necessário ter o Docker Desktop instalado e em execução.

**Iniciar o Docker Desktop:**
1. Abra o Docker Desktop.
2. Aguarde até que o Docker esteja iniciado.
3. Verifique se o Docker está funcionando executando:
   ```bash
   docker --version
   ```

## 🗄️ 2. Executar o MySQL

O banco de dados MySQL será executado em um container Docker.

Execute:
```bash
docker run -d   --name mysql   --rm   -e MYSQL_ROOT_PASSWORD=root_pwd   -e MYSQL_DATABASE=study   -e MYSQL_USER=new_user   -e MYSQL_PASSWORD=my_pwd   -p 3306:3306   mysql
```

**Configurações do banco:**

| Configuração | Valor |
| :--- | :--- |
| Banco de dados | `study` |
| Usuário | `new_user` |
| Senha | `my_pwd` |
| Senha do root | `root_pwd` |
| Porta | `3306` |

Para verificar se o MySQL está executando:
```bash
docker ps
```
> ⚠️ **Importante:** aguarde alguns segundos após iniciar o MySQL para que o banco esteja completamente inicializado antes de iniciar a API.

## 📦 3. Baixar a imagem da API

A imagem da aplicação está publicada no Docker Hub: `amrals/cp1_microservices1`.

Para baixar a imagem:
```bash
docker pull amrals/cp1_microservices1:latest
```

## 🚀 4. Executar a API

Após baixar a imagem, execute:
```bash
docker run --name cp4   -p 8080:8080   -e DB_SERVER_URL=host.docker.internal   -e DB_SERVER_PORT=3306   -e DB_SCHEMA=study   -e DB_USER=new_user   -e DB_PWD=my_pwd   -e SPRING_PROFILES_ACTIVE=prd   amrals/cp1_microservices1:latest
```

**O que esse comando configura?**

| Configuração | Valor | Descrição |
| :--- | :--- | :--- |
| `-p 8080:8080` | `8080:8080` | Mapeia a porta da aplicação |
| `DB_SERVER_URL` | `host.docker.internal` | Endereço do MySQL |
| `DB_SERVER_PORT` | `3306` | Porta do MySQL |
| `DB_SCHEMA` | `study` | Banco utilizado pela aplicação |
| `DB_USER` | `new_user` | Usuário do banco |
| `DB_PWD` | `my_pwd` | Senha do banco |
| `SPRING_PROFILES_ACTIVE`| `prd` | Profile ativo do Spring |

A aplicação será executada na porta `8080`.

## ⚙️ 5. Variáveis de ambiente

A aplicação necessita das seguintes variáveis de ambiente:

*   **`DB_SERVER_URL`**: Endereço utilizado para localizar o servidor MySQL (`host.docker.internal`). Como o MySQL está sendo executado em um container com a porta 3306 publicada no host, a API utiliza `host.docker.internal` para acessar o banco.
*   **`DB_SERVER_PORT`**: Porta utilizada pelo MySQL (`3306`).
*   **`DB_SCHEMA`**: Nome do banco de dados (`study`).
*   **`DB_USER`**: Usuário utilizado para conexão com o MySQL (`new_user`).
*   **`DB_PWD`**: Senha utilizada pelo usuário do banco (`my_pwd`).
*   **`SPRING_PROFILES_ACTIVE`**: Profile do Spring Boot utilizado pela aplicação (`prd`).

## 🔗 6. Conexão com o banco de dados

A aplicação utiliza as variáveis de ambiente para montar a URL de conexão com o MySQL:
```properties
spring.datasource.url=jdbc:mysql://${DB_SERVER_URL}:${DB_SERVER_PORT}/${DB_SCHEMA}?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=${DB_USER}
spring.datasource.password=${DB_PWD}
```

Com as configurações utilizadas no Docker, a conexão será equivalente a:
`jdbc:mysql://host.docker.internal:3306/study`

## 📑 7. Swagger / OpenAPI

A documentação da API está disponível através do Swagger UI.

O Swagger foi configurado para utilizar a raiz da aplicação:
```properties
springdoc.swagger-ui.path=/
```

Após iniciar a API, acesse:
[http://localhost:8080/](http://localhost:8080/)

A interface permite visualizar e testar os endpoints disponíveis na aplicação, incluindo operações:
*   `GET`
*   `POST`
*   `PUT`
*   `DELETE`

## 🔎 8. Verificar a execução

Para verificar se os containers estão em execução:
```bash
docker ps
```
Os containers `mysql` e `cp4` deverão estar ativos.

**Logs da API:**
```bash
docker logs -f cp4
```

**Logs do MySQL:**
```bash
docker logs -f mysql
```

## 🛑 9. Parar os containers

Para parar a API:
```bash
docker stop cp4
```

Para parar o MySQL:
```bash
docker stop mysql
```
> O container do MySQL será removido automaticamente após ser parado, pois foi criado utilizando a opção `--rm`.

## 💻 10. Execução local com Maven

Também é possível executar a aplicação diretamente pelo código-fonte, sem utilizar a imagem Docker.

Na pasta raiz do projeto, onde está localizado o `pom.xml`, execute:
```bash
mvn spring-boot:run
```
Essa opção exige que o ambiente Java/Maven esteja configurado localmente.
*Para a execução da entrega utilizando Docker, utilize as instruções apresentadas anteriormente.*

## 📋 11. Execução completa

Para executar o projeto utilizando a imagem publicada no Docker Hub, siga esta sequência:

**1. Inicie o MySQL:**
```bash
docker run -d   --name mysql   --rm   -e MYSQL_ROOT_PASSWORD=root_pwd   -e MYSQL_DATABASE=study   -e MYSQL_USER=new_user   -e MYSQL_PASSWORD=my_pwd   -p 3306:3306   mysql
```

**2. Baixe a imagem da API:**
```bash
docker pull amrals/cp1_microservices1:latest
```

**3. Execute a API:**
```bash
docker run --name cp4   -p 8080:8080   -e DB_SERVER_URL=host.docker.internal   -e DB_SERVER_PORT=3306   -e DB_SCHEMA=study   -e DB_USER=new_user   -e DB_PWD=my_pwd   -e SPRING_PROFILES_ACTIVE=prd   amrals/cp1_microservices1:latest
```

**4. Acesse a documentação:**
Abra no navegador: [http://localhost:8080/](http://localhost:8080/)

## 🛠️ Tecnologias

*   ☕ Java 17
*   🍃 Spring Boot
*   💾 Spring Data JPA
*   🗄️ Hibernate
*   🐬 MySQL
*   🏗️ Maven
*   🐳 Docker
*   ☁️ Docker Hub
*   📄 Swagger / OpenAPI