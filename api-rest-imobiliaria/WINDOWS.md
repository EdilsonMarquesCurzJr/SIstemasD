# 🪟 Instruções para Windows

## Pré-requisitos

1. **Node.js**: Baixe e instale do [https://nodejs.org](https://nodejs.org) (versão LTS recomendada)
2. **npm**: Vem incluído no Node.js
3. **PowerShell** ou **CMD**: Disponível nativamente no Windows

## Instalação Passo a Passo

### 1. Abrir PowerShell ou CMD

- Pressione `Win + R`
- Digite `powershell` ou `cmd`
- Pressione Enter

### 2. Navegar até a pasta do projeto

```powershell
cd "C:\Users\marqu\OneDrive\Área de Trabalho\SIstemasD\api-rest-imobiliaria"
```

### 3. Instalar dependências

```powershell
npm install
```

Você verá algo como:

```
up to date, audited 1 package in 1.23s
```

### 4. Iniciar o JSON Server

```powershell
npm start
```

Você verá:

```
JSON Server is running
Press ENTER to stop
```

## Testando a API no Windows

### Opção 1: PowerShell com Invoke-WebRequest

```powershell
# Listar clientes
Invoke-WebRequest -Uri "http://localhost:3000/clientes" -Method Get

# Criar cliente
$body = @{
    nome = "Novo Cliente"
    cpf = "123.456.789-01"
    telefone = "(11) 98765-4321"
    email = "novo@email.com"
} | ConvertTo-Json

Invoke-WebRequest -Uri "http://localhost:3000/clientes" -Method Post -Headers @{"Content-Type"="application/json"} -Body $body
```

### Opção 2: Usar curl (Windows 10+)

```cmd
:: Listar clientes
curl -X GET http://localhost:3000/clientes

:: Criar cliente
curl -X POST http://localhost:3000/clientes ^
  -H "Content-Type: application/json" ^
  -d "{\"nome\":\"Novo Cliente\",\"cpf\":\"123.456.789-01\",\"telefone\":\"(11) 98765-4321\",\"email\":\"novo@email.com\"}"
```

### Opção 3: Postman (Recomendado)

1. Baixe Postman: [https://www.postman.com/downloads](https://www.postman.com/downloads)
2. Instale e execute
3. Crie uma nova requisição:
   - Método: GET
   - URL: `http://localhost:3000/clientes`
   - Clique em Send

### Opção 4: Swagger Editor Online

1. Acesse: [https://editor.swagger.io](https://editor.swagger.io)
2. Clique em **File > Import File**
3. Selecione `openapi.yaml`
4. Clique em **Try it out** para testar cada endpoint

## Testes em Batch Script (exemplo)

Crie um arquivo `teste.cmd`:

```batch
@echo off
setlocal enabledelayedexpansion

echo ===== TESTANDO API =====
echo.

echo 1. Listando clientes...
curl -X GET http://localhost:3000/clientes
echo.

echo 2. Obtendo cliente 1...
curl -X GET http://localhost:3000/clientes/1
echo.

echo 3. Listando imoveis...
curl -X GET http://localhost:3000/imoveis
echo.

echo 4. Listando locacoes...
curl -X GET http://localhost:3000/locacoes
echo.

pause
```

Salve na pasta do projeto e execute com:

```cmd
teste.cmd
```

## Navegador Web

Teste GET requests diretamente no navegador:

1. Abra o navegador
2. Digite: `http://localhost:3000/clientes`
3. Você verá a lista em JSON

## Portas Alternativas

Se a porta 3000 já estiver em uso:

```powershell
# Usando porta 5000
npx json-server --watch db.json --port 5000
```

## Parar o Servidor

- Pressione `Ctrl + C` no PowerShell/CMD onde o JSON Server está rodando
- Ou pressione `ENTER` após "Press ENTER to stop"

## Estrutura de Pastas Esperada

```
C:\Users\marqu\OneDrive\Área de Trabalho\SIstemasD\
└── api-rest-imobiliaria\
    ├── node_modules\           (criado após npm install)
    ├── openapi.yaml
    ├── db.json
    ├── package.json
    ├── package-lock.json       (criado após npm install)
    ├── routes.json
    ├── README.md
    ├── exemplos-curl.sh
    ├── WINDOWS.md              (este arquivo)
    └── .gitignore
```

## Erros Comuns

### "npm: comando não encontrado"

- Node.js não está instalado ou não está no PATH
- Solução: Instale Node.js de novo e reinicie o PowerShell

### "Porta 3000 já em uso"

- Outra aplicação está usando a porta
- Solução: Use outra porta com `--port 5000`

### "Access Denied" ao instalar

- Tente com privilégios de administrador:
  - Clique direito no PowerShell
  - Selecione "Executar como administrador"

## Próximos Passos

1. ✅ Abrir em Swagger: [https://editor.swagger.io](https://editor.swagger.io)
2. ✅ Testar endpoints no Postman
3. ✅ Explorar o db.json
4. ✅ Modificar dados e entender o relacionamento entre entidades

---

Qualquer dúvida, consulte o `README.md` principal!
