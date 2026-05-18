# 🏠 API REST Sistema Imobiliário

Uma API RESTful completa para gerenciamento de sistema imobiliário, desenvolvida com **API Design First** usando **OpenAPI 3.0** e **Swagger**.

## 📋 Conteúdo do Projeto

```
api-rest-imobiliaria/
├── openapi.yaml          # Especificação OpenAPI 3.0 completa
├── db.json               # Banco de dados JSON com dados fake
├── package.json          # Dependências do projeto
├── routes.json           # Rotas customizadas (opcional)
└── README.md             # Este arquivo
```

## 🎯 Entidades

### Cliente

- **id** (integer): Identificador único
- **nome** (string): Nome completo
- **cpf** (string): CPF formatado (999.999.999-99)
- **telefone** (string): Telefone formatado
- **email** (string): Email válido

### Imóvel

- **id** (integer): Identificador único
- **endereco** (string): Endereço completo
- **tipo** (enum): apartamento, casa, kitnet, sala
- **valorAluguel** (number): Valor mensal em reais
- **disponivel** (boolean): Disponibilidade para locação

### Locação

- **id** (integer): Identificador único
- **dataInicio** (date): Início da locação (YYYY-MM-DD)
- **dataFim** (date): Fim da locação (YYYY-MM-DD)
- **valorMensal** (number): Valor mensal
- **clienteId** (integer): Referência ao Cliente
- **imovelId** (integer): Referência ao Imóvel

## 📡 Endpoints REST

### Clientes

#### Listar todos

```bash
GET /clientes
```

**Resposta (200):**

```json
[
  {
    "id": 1,
    "nome": "João Silva",
    "cpf": "123.456.789-00",
    "telefone": "(11) 98765-4321",
    "email": "joao.silva@email.com"
  }
]
```

#### Obter por ID

```bash
GET /clientes/1
```

**Resposta (200):**

```json
{
  "id": 1,
  "nome": "João Silva",
  "cpf": "123.456.789-00",
  "telefone": "(11) 98765-4321",
  "email": "joao.silva@email.com"
}
```

**Resposta (404):**

```json
{
  "mensagem": "Cliente com ID 999 não encontrado"
}
```

#### Criar novo

```bash
POST /clientes
Content-Type: application/json

{
  "nome": "Pedro Ferreira",
  "cpf": "321.654.987-44",
  "telefone": "(85) 98888-7777",
  "email": "pedro.ferreira@email.com"
}
```

**Resposta (201):**

```json
{
  "id": 6,
  "nome": "Pedro Ferreira",
  "cpf": "321.654.987-44",
  "telefone": "(85) 98888-7777",
  "email": "pedro.ferreira@email.com"
}
```

#### Atualizar

```bash
PUT /clientes/1
Content-Type: application/json

{
  "nome": "João Silva Atualizado",
  "cpf": "123.456.789-00",
  "telefone": "(11) 99999-9999",
  "email": "joao.novo@email.com"
}
```

**Resposta (200):**

```json
{
  "id": 1,
  "nome": "João Silva Atualizado",
  "cpf": "123.456.789-00",
  "telefone": "(11) 99999-9999",
  "email": "joao.novo@email.com"
}
```

#### Deletar

```bash
DELETE /clientes/1
```

**Resposta (204):** Sem corpo

---

### Imóveis

#### Listar todos (com filtros opcionais)

```bash
GET /imoveis
GET /imoveis?disponivel=true
GET /imoveis?tipo=apartamento
```

**Resposta (200):**

```json
[
  {
    "id": 1,
    "endereco": "Rua das Flores, 123 - Apto 101 - São Paulo, SP",
    "tipo": "apartamento",
    "valorAluguel": 2500.0,
    "disponivel": true
  }
]
```

#### Obter por ID

```bash
GET /imoveis/1
```

**Resposta (200):**

```json
{
  "id": 1,
  "endereco": "Rua das Flores, 123 - Apto 101 - São Paulo, SP",
  "tipo": "apartamento",
  "valorAluguel": 2500.0,
  "disponivel": true
}
```

#### Criar novo

```bash
POST /imoveis
Content-Type: application/json

{
  "endereco": "Rua Nova, 789 - Salvador, BA",
  "tipo": "casa",
  "valorAluguel": 3500.00,
  "disponivel": true
}
```

**Resposta (201):**

```json
{
  "id": 8,
  "endereco": "Rua Nova, 789 - Salvador, BA",
  "tipo": "casa",
  "valorAluguel": 3500.0,
  "disponivel": true
}
```

#### Atualizar

```bash
PUT /imoveis/1
Content-Type: application/json

{
  "endereco": "Rua das Flores, 123 - Apto 101 - São Paulo, SP",
  "tipo": "apartamento",
  "valorAluguel": 2700.00,
  "disponivel": false
}
```

**Resposta (200):**

```json
{
  "id": 1,
  "endereco": "Rua das Flores, 123 - Apto 101 - São Paulo, SP",
  "tipo": "apartamento",
  "valorAluguel": 2700.0,
  "disponivel": false
}
```

#### Deletar

```bash
DELETE /imoveis/1
```

**Resposta (204):** Sem corpo

---

### Locações

#### Listar todas (com filtros opcionais)

```bash
GET /locacoes
GET /locacoes?clienteId=1
GET /locacoes?imovelId=1
GET /locacoes?clienteId=1&imovelId=1
```

**Resposta (200):**

```json
[
  {
    "id": 1,
    "dataInicio": "2024-01-15",
    "dataFim": "2025-01-15",
    "valorMensal": 2500.0,
    "clienteId": 1,
    "imovelId": 1
  }
]
```

#### Obter por ID

```bash
GET /locacoes/1
```

**Resposta (200):**

```json
{
  "id": 1,
  "dataInicio": "2024-01-15",
  "dataFim": "2025-01-15",
  "valorMensal": 2500.0,
  "clienteId": 1,
  "imovelId": 1
}
```

#### Criar nova

```bash
POST /locacoes
Content-Type: application/json

{
  "dataInicio": "2024-06-01",
  "dataFim": "2025-06-01",
  "valorMensal": 3200.00,
  "clienteId": 4,
  "imovelId": 5
}
```

**Resposta (201):**

```json
{
  "id": 7,
  "dataInicio": "2024-06-01",
  "dataFim": "2025-06-01",
  "valorMensal": 3200.0,
  "clienteId": 4,
  "imovelId": 5
}
```

#### Atualizar

```bash
PUT /locacoes/1
Content-Type: application/json

{
  "dataInicio": "2024-01-15",
  "dataFim": "2025-06-15",
  "valorMensal": 2600.00,
  "clienteId": 1,
  "imovelId": 1
}
```

**Resposta (200):**

```json
{
  "id": 1,
  "dataInicio": "2024-01-15",
  "dataFim": "2025-06-15",
  "valorMensal": 2600.0,
  "clienteId": 1,
  "imovelId": 1
}
```

#### Deletar

```bash
DELETE /locacoes/1
```

**Resposta (204):** Sem corpo

---

## 🚀 Como Usar

### Pré-requisitos

- **Node.js** 14+ instalado
- **npm** ou **yarn**
- **cURL**, **Postman** ou navegador para testar

### Instalação

1. **Navegue até a pasta do projeto:**

```bash
cd api-rest-imobiliaria
```

2. **Instale as dependências:**

```bash
npm install
```

### Executar JSON Server

```bash
npm start
```

Ou com atraso de resposta (simular latência):

```bash
npm run dev
```

Ou com rotas customizadas:

```bash
npm run start-with-routes
```

**Saída esperada:**

```
  \\ \\\\
 \\\\  ////
////  \\\\
\\\\  ////
 \\\\////
  \\\\

 JSON Server is running

Press ENTER to stop
```

A API estará disponível em: **http://localhost:3000**

---

## 📚 Abrir no Swagger Editor

### Opção 1: Online (Recomendado)

1. Acesse: [https://editor.swagger.io](https://editor.swagger.io)
2. Clique em **File > Import File**
3. Selecione o arquivo `openapi.yaml`
4. A documentação interativa será carregada!

### Opção 2: Swagger UI Local (Com Docker)

Se tiver Docker instalado:

```bash
docker run -p 8080:8080 \
  -e SWAGGER_JSON=/openapi.yaml \
  -v $(pwd)/openapi.yaml:/openapi.yaml \
  swaggerapi/swagger-ui
```

Acesse: **http://localhost:8080**

### Opção 3: Copiar Conteúdo YAML

1. Abra [https://editor.swagger.io](https://editor.swagger.io)
2. Copie todo o conteúdo de `openapi.yaml`
3. Cole no editor online
4. A documentação será atualizada automaticamente

---

## 🧪 Testando os Endpoints

### Usando cURL

#### GET - Listar clientes

```bash
curl -X GET http://localhost:3000/clientes
```

#### GET - Obter cliente específico

```bash
curl -X GET http://localhost:3000/clientes/1
```

#### POST - Criar cliente

```bash
curl -X POST http://localhost:3000/clientes \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Lucas Martins",
    "cpf": "555.666.777-88",
    "telefone": "(47) 98888-7777",
    "email": "lucas.martins@email.com"
  }'
```

#### PUT - Atualizar cliente

```bash
curl -X PUT http://localhost:3000/clientes/1 \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "João Silva Atualizado",
    "cpf": "123.456.789-00",
    "telefone": "(11) 99999-9999",
    "email": "joao.novo@email.com"
  }'
```

#### DELETE - Deletar cliente

```bash
curl -X DELETE http://localhost:3000/clientes/1
```

---

### Usando Postman

1. Abra o **Postman**
2. Clique em **Import**
3. Selecione **Paste Raw Text**
4. Cole o conteúdo do `openapi.yaml`
5. Clique em **Import**
6. Suas requisições serão organizadas automaticamente!

#### Ou crie manualmente:

**Exemplo: Listar Clientes**

- Método: `GET`
- URL: `http://localhost:3000/clientes`
- Clique em **Send**

**Exemplo: Criar Cliente**

- Método: `POST`
- URL: `http://localhost:3000/clientes`
- Body (raw JSON):

```json
{
  "nome": "Fernanda Gomes",
  "cpf": "999.888.777-66",
  "telefone": "(62) 99999-9999",
  "email": "fernanda.gomes@email.com"
}
```

- Clique em **Send**

---

## 💾 Dados Fake Iniciais

O arquivo `db.json` já contém dados iniciais:

**5 Clientes:**

- João Silva
- Maria Santos
- Carlos Oliveira
- Ana Costa
- Pedro Ferreira

**7 Imóveis:**

- Apartamentos em São Paulo e Belo Horizonte
- Casa no Rio de Janeiro
- Kitnet em Belo Horizonte
- Sala comercial em Curitiba
- Apartamento na praia em Vila Velha

**6 Locações:**

- Relacionando clientes e imóveis

---

## 🎨 Recursos da Especificação OpenAPI

✅ **Paths Completos:**

- Operações CRUD para cada entidade
- Parâmetros de path e query
- Request bodies validados

✅ **Schemas Detalhados:**

- Definição de tipos
- Validações (minLength, maxLength, pattern, format)
- Enums para tipos limitados
- Exemplos em cada propriedade

✅ **Respostas Padronizadas:**

- Códigos HTTP corretos (200, 201, 204, 400, 404, 500)
- Exemplos de sucesso e erro
- Estrutura de erro consistente

✅ **Boas Práticas REST:**

- Nomes plurais para recursos
- Verbos HTTP semanticamente corretos
- IDs numéricos para recursos
- Relacionamentos via IDs

✅ **Documentação:**

- Descrições completas de operações
- Parâmetros documentados
- Exemplos práticos em JSON

---

## 📝 Estrutura de Resposta de Erro

```json
{
  "mensagem": "Mensagem descritiva do erro",
  "detalhes": [
    {
      "campo": "nome_do_campo",
      "erro": "Descrição do problema"
    }
  ]
}
```

---

## 🔗 Relacionamentos Entre Entidades

```
Cliente (1) ----< (N) Locação
Imóvel  (1) ----< (N) Locação
```

Exemplo de consultas relacionadas:

```bash
# Locações de um cliente específico
GET /locacoes?clienteId=1

# Locações de um imóvel específico
GET /locacoes?imovelId=1
```

---

## ⚙️ Personalizar Porta

Para usar uma porta diferente:

```bash
npx json-server --watch db.json --port 5000
```

Acesse em: **http://localhost:5000**

---

## 📖 Referências

- [OpenAPI 3.0 Specification](https://spec.openapis.org/oas/v3.0.0)
- [JSON Server Documentation](https://github.com/typicode/json-server)
- [Swagger Editor](https://editor.swagger.io)
- [REST API Best Practices](https://restfulapi.net/)

---

## 📄 Licença

MIT

---

## ✨ Próximos Passos (Opcionais)

1. **Persistência Real:** Substituir JSON Server por banco de dados (PostgreSQL, MongoDB)
2. **Autenticação:** Adicionar JWT ou OAuth2
3. **Validação Avançada:** Implementar validações customizadas
4. **Paginação:** Adicionar limite e offset nas listas
5. **Rate Limiting:** Proteger contra abuso
6. **CORS:** Configurar CORS se necessário
7. **Logging:** Adicionar logs estruturados
8. **Testes:** Criar testes automatizados

---

Desenvolvido com ❤️ usando OpenAPI Design First
