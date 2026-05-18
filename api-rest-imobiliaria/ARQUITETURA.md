# 🏗️ Arquitetura e Boas Práticas REST

## Diagrama de Relacionamentos

```
┌─────────────────────────────────────────────────────────────┐
│                    API REST Imobiliária                      │
│                      (OpenAPI 3.0)                           │
└─────────────────────────────────────────────────────────────┘

┌─────────────────┐         ┌──────────────┐         ┌──────────┐
│    CLIENTES     │ 1 ------< N │  LOCAÇÕES  │ N -----> 1│ IMÓVEIS │
├─────────────────┤         ├──────────────┤         ├──────────┤
│ id              │         │ id           │         │ id       │
│ nome            │         │ dataInicio   │         │ endereco │
│ cpf             │         │ dataFim      │         │ tipo     │
│ telefone        │         │ valorMensal  │         │ valor    │
│ email           │         │ clienteId    │         │ disponív│
└─────────────────┘         │ imovelId     │         └──────────┘
                            └──────────────┘

Relacionamento: Um Cliente pode ter várias Locações
              Uma Locação referencia um Imóvel
```

## Estrutura de Pasta

```
api-rest-imobiliaria/
├── openapi.yaml                    # Especificação OpenAPI 3.0
├── db.json                         # Banco de dados JSON (fake)
├── package.json                    # Configuração npm
├── routes.json                     # Rotas customizadas
├── postman-collection.json         # Coleção para importar no Postman
├── exemplos-curl.sh                # Exemplos em bash/curl
├── exemplos-powershell.ps1         # Exemplos em PowerShell
├── README.md                       # Documentação principal
├── WINDOWS.md                      # Guia específico Windows
├── ARQUITETURA.md                  # Este arquivo
└── .gitignore                      # Arquivos a ignorar
```

## Padrões REST Utilizados

### 1. **Nomes de Recursos (Plurais)**

```
✅ Correto:   GET /clientes
❌ Incorreto: GET /cliente
✅ Correto:   GET /imoveis
❌ Incorreto: GET /imovel
```

### 2. **Verbos HTTP Semanticamente Corretos**

| Operação  | Verbo  | Código | Idempotente |
| --------- | ------ | ------ | ----------- |
| Listar    | GET    | 200    | ✅ Sim      |
| Obter 1   | GET    | 200    | ✅ Sim      |
| Criar     | POST   | 201    | ❌ Não      |
| Atualizar | PUT    | 200    | ✅ Sim      |
| Deletar   | DELETE | 204    | ✅ Sim      |

### 3. **Identificadores Numéricos**

```
✅ Correto:   /clientes/1
❌ Incorreto: /clientes/uuid-long-string
```

### 4. **Códigos HTTP Corretos**

```
2xx - Sucesso
├── 200 OK              → GET, PUT com resposta
├── 201 Created         → POST bem-sucedido
└── 204 No Content      → DELETE bem-sucedido

4xx - Erro do Cliente
├── 400 Bad Request     → Dados inválidos
└── 404 Not Found       → Recurso não existe

5xx - Erro do Servidor
└── 500 Server Error    → Erro interno
```

### 5. **Estrutura de Respostas**

#### Sucesso com Dados

```json
{
  "id": 1,
  "nome": "João Silva",
  "cpf": "123.456.789-00",
  "telefone": "(11) 98765-4321",
  "email": "joao.silva@email.com"
}
```

#### Sucesso Lista

```json
[
  { "id": 1, "nome": "João Silva", ... },
  { "id": 2, "nome": "Maria Santos", ... }
]
```

#### Erro Estruturado

```json
{
  "mensagem": "Validação falhou",
  "detalhes": [
    {
      "campo": "cpf",
      "erro": "CPF já cadastrado"
    }
  ]
}
```

### 6. **Filtros com Query Parameters**

```
GET /clientes               → Lista todos
GET /imoveis?disponivel=true    → Filtra disponíveis
GET /imoveis?tipo=apartamento   → Filtra por tipo
GET /locacoes?clienteId=1       → Filtra por cliente
```

## Fluxo de Dados

```
1. REQUEST
   ├─ Client (Postman/curl)
   ├─ HTTP Method (GET, POST, PUT, DELETE)
   ├─ URL (http://localhost:3000/recurso)
   ├─ Headers (Content-Type, etc)
   └─ Body (JSON para POST/PUT)
          ↓
2. JSON SERVER
   ├─ Recebe requisição
   ├─ Processa no db.json
   ├─ Valida e executa
   └─ Prepara resposta
          ↓
3. RESPONSE
   ├─ Status Code (200, 201, 400, 404, etc)
   ├─ Headers (Content-Type: application/json)
   └─ Body (JSON com dados ou erro)
          ↓
4. CLIENT
   └─ Processa resposta
```

## Exemplo Completo: Criar Locação

### Request

```http
POST /locacoes HTTP/1.1
Host: localhost:3000
Content-Type: application/json

{
  "dataInicio": "2024-06-01",
  "dataFim": "2025-06-01",
  "valorMensal": 3200.00,
  "clienteId": 4,
  "imovelId": 5
}
```

### Response (201 Created)

```http
HTTP/1.1 201 Created
Content-Type: application/json

{
  "id": 7,
  "dataInicio": "2024-06-01",
  "dataFim": "2025-06-01",
  "valorMensal": 3200.00,
  "clienteId": 4,
  "imovelId": 5
}
```

## Validações Implementadas

### Cliente

- ✅ Nome: 3-255 caracteres
- ✅ CPF: Formato XXX.XXX.XXX-XX
- ✅ Telefone: Formato (XX) XXXXX-XXXX
- ✅ Email: Formato válido

### Imóvel

- ✅ Endereço: 10-500 caracteres
- ✅ Tipo: enum (apartamento, casa, kitnet, sala)
- ✅ Valor: > 0
- ✅ Disponível: boolean

### Locação

- ✅ Data Fim: > Data Início
- ✅ Valor Mensal: > 0
- ✅ Cliente/Imóvel: Deve existir

## Boas Práticas Implementadas

### ✅ Segurança

- Validação de entrada em todos os campos
- Tipos de dados rigorosamente definidos
- Estrutura de erro padronizada

### ✅ Usabilidade

- Nomes descritivos e plurais
- Documentação completa com exemplos
- Código HTTP semântico

### ✅ Escalabilidade

- Estrutura pronta para expansão
- Schemas reutilizáveis
- Suporte a filtros e paginação

### ✅ Manutenibilidade

- OpenAPI como single source of truth
- Separação clara de camadas
- Documentação gerada automaticamente

## Extensões Futuras

### Autenticação

```yaml
components:
  securitySchemes:
    bearerAuth:
      type: http
      scheme: bearer
```

### Paginação

```yaml
parameters:
  - name: limit
    in: query
    schema:
      type: integer
      default: 10
  - name: offset
    in: query
    schema:
      type: integer
      default: 0
```

### Rate Limiting

```yaml
headers:
  X-RateLimit-Limit:
    schema:
      type: integer
  X-RateLimit-Remaining:
    schema:
      type: integer
```

### Versionamento

```
GET /v1/clientes
GET /v2/clientes
```

## Teste Integracao Completa

### Cenário: Criar Nova Locação

1. **Verificar Cliente Existe**

   ```bash
   GET /clientes/4
   ```

2. **Verificar Imóvel Existe e Está Disponível**

   ```bash
   GET /imoveis/5
   # Verificar: "disponivel": true
   ```

3. **Criar Locação**

   ```bash
   POST /locacoes
   {
     "dataInicio": "2024-06-01",
     "dataFim": "2025-06-01",
     "valorMensal": 3200.00,
     "clienteId": 4,
     "imovelId": 5
   }
   ```

4. **Confirmar Locação Criada**

   ```bash
   GET /locacoes/7
   ```

5. **Listar Todas as Locações do Cliente**
   ```bash
   GET /locacoes?clienteId=4
   ```

## Performance

### Otimizações Implementadas

✅ **Índices Naturais**

- IDs são numéricos (busca rápida)
- Relacionamentos via IDs simples

✅ **Sem N+1 Queries**

- Dados desnormalizados no db.json
- Filtros com query parameters

✅ **Caching Possível**

- Respostas GET são idempotentes
- Cache-Control pode ser adicionado

## Conformidade

### ✅ RESTful Level 2

- Usa HTTP verbos corretamente
- Usa códigos HTTP semanticamente
- Identifica recursos via URIs

### ✅ OpenAPI 3.0 Completo

- Todos os paths documentados
- Todos os schemas validados
- Exemplos em todas as operações

### ✅ Swagger Compatible

- Importável no Swagger Editor
- Gerador de código automático
- UI interativa

---

**Desenvolvido seguindo as melhores práticas de API REST Design!** 🚀
