# 🚀 Ambiente Docker Multi-Container

Este projeto configura um ambiente com **Node.js** e **MySQL** utilizando Docker e Docker Compose.

---

## 🧱 Estrutura

* **api-rocket** → aplicação Node.js
* **mysql** → banco de dados MySQL
* **primeira-network** → rede customizada isolada
* **db** → volume persistente do banco

---

## ⚙️ Passos de Configuração

### 1. Criar o arquivo `.env`

```bash
MYSQL_ROOT_PASSWORD=root
MYSQL_DATABASE=rocketseat-db
MYSQL_USER=admin
MYSQL_PASSWORD=root
```

### 2. Build e execução dos containers

```bash
docker-compose up -d --build
```

### 3. Verificar status

```bash
docker-compose ps
```

### 4. Testar conexão entre containers

```bash
docker exec -it api-rocket ping mysql
```

---

## 🧩 Variáveis de Ambiente

A aplicação usa as variáveis configuradas no arquivo `.env`:

* `DB_HOST` → host do banco (mysql)
* `DB_PORT` → porta (3306)
* `DB_NAME` → nome do banco
* `DB_USER` → usuário
* `DB_PASS` → senha

---

## 💾 Persistência de Dados

O volume `db` garante que os dados do MySQL sejam preservados mesmo que o container seja removido:

```yaml
volumes:
  db:
```

---

## 🔐 Segurança

* O **usuário root** não é usado diretamente pela aplicação.
* Um **usuário dedicado (`admin`)** foi criado com permissões limitadas.
* Senhas e variáveis sensíveis são gerenciadas via `.env` (não versionado no Git).

---

## 🧰 Comandos Úteis

* **Parar containers:**

  ```bash
  docker-compose down
  ```
* **Remover tudo (inclusive volumes):**

  ```bash
  docker-compose down -v
  ```
* **Ver logs:**

  ```bash
  docker-compose logs -f
  ```

---

## 🧪 Testando a API com curl

Depois que os containers estiverem em execução, você pode testar a aplicação com o comando `curl`.

### Exemplo 1: Verificar se a API está rodando

```bash
curl http://localhost:3001
```

### Exemplo 2: Enviar uma requisição POST (caso sua API aceite criação de dados)

```bash
curl -X POST http://localhost:3001/users \
  -H "Content-Type: application/json" \
  -d '{"name": "João Silva", "email": "joao@example.com"}'
```

### Exemplo 3: Buscar dados (GET)

```bash
curl http://localhost:3001/users
```

> Substitua os endpoints conforme as rotas disponíveis na sua API.

---

## ✅ Resultado Esperado

* Ambiente **multi-container funcional** (API + Banco)
* Dados persistentes via **volumes**
* Configurações seguras com **variáveis de ambiente**
* Rede isolada e comunicação entre containers
* API testada com sucesso via **curl**

