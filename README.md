# API de Gerenciamento de Tarefas

Esta é uma API RESTful para gerenciamento de tarefas, desenvolvida em Java 21 com Spring Boot, usando MySQL e Lombok.

## Funcionalidades

- Criar tarefa
- Consultar todas as tarefas
- Consultar tarefa por ID
- Atualizar tarefa
- Remover tarefa

## Pré-requisitos

- Java 21 LTS
- Maven 3.6+
- MySQL 8.0+

## Configuração do Banco de Dados

1. Instale o MySQL
2. Crie um banco de dados chamado `tarefas_db` (ou qualquer nome de sua preferência)
3. Atualize as credenciais no arquivo `src/main/resources/application.properties`:
   ```properties
   spring.datasource.username=seu_usuario
   spring.datasource.password=sua_senha
   ```

## Como Executar

### Opção 1: Script Bash (Mais Prático)
```bash
./run.sh
```

### Opção 2: Maven Direto
```bash
mvn spring-boot:run
```

### Opção 3: JAR Executável
```bash
mvn clean package
java -jar target/tarefas-api-0.0.1-SNAPSHOT.jar
```

A aplicação estará disponível em: `http://localhost:8080`

## Endpoints da API

- `GET /tarefas` - Lista todas as tarefas
- `GET /tarefas/{id}` - Obtém tarefa por ID
- `POST /tarefas` - Cria nova tarefa
- `PUT /tarefas/{id}` - Atualiza tarefa
- `DELETE /tarefas/{id}` - Remove tarefa

### Exemplo de JSON para POST/PUT:
```json
{
  "nome": "Desenvolver API REST",
  "dataEntrega": "2025-09-01",
  "responsavel": "João Silva"
}
```

## Testes com Postman

1. Importe o arquivo `Tarefas_API_Postman_Collection.json` no Postman
2. Execute as requisições na ordem sugerida
3. Tire prints das requisições e respostas para documentação

### Variáveis da Coleção
- `baseUrl`: http://localhost:8080 (URL base da API)
- `id`: 1 (ID da tarefa para testes - ajuste conforme necessário)

## Estrutura do Projeto

```
src/
├── main/
│   ├── java/com/example/tarefas/
│   │   ├── Tarefa.java              # Entidade JPA
│   │   ├── TarefaRepository.java    # Interface Repository
│   │   ├── TarefaController.java    # Controller REST
│   │   └── TarefasApiApplication.java # Classe Principal
│   └── resources/
│       └── application.properties   # Configurações
└── test/                           # Testes (futuramente)
```

## Tecnologias Utilizadas

- **Java 21 LTS**
- **Spring Boot 3.2.0**
- **Spring Data JPA**
- **MySQL**
- **Lombok**
- **Maven**

## Configurações do Projeto

- **DDL Auto**: `update` - Cria/atualiza tabelas automaticamente
- **Dialect**: MySQL
- **Porta**: 8080
- **Logs SQL**: Habilitados para desenvolvimento

## Desenvolvimento

Para contribuir ou modificar:

1. Faça suas alterações
2. Execute `mvn clean compile` para verificar se não há erros
3. Execute `mvn spring-boot:run` para testar
4. Use o Postman para testar os endpoints

## Arquivos de Configuração

- `.gitignore` - Arquivos ignorados pelo Git
- `.gitattributes` - Configurações de tratamento de arquivos pelo Git
- `.editorconfig` - Padronização de configurações de editor
- `Tarefas_API_Postman_Collection.json` - Coleção de testes do Postman

## Próximos Passos

- Implementar validações
- Adicionar testes unitários
- Implementar autenticação/autorização
- Adicionar documentação com Swagger
