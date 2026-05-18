# ⚡ Guia de Início Rápido

## 🚀 Em 5 Minutos

### 1. Abra PowerShell/CMD

```powershell
cd "C:\Users\marqu\OneDrive\Área de Trabalho\SIstemasD\api-rest-imobiliaria"
```

### 2. Instale Dependências

```powershell
npm install
```

### 3. Inicie o Servidor

```powershell
npm start
```

**Esperado:**

```
JSON Server is running
Press ENTER to stop

  \\ \\\\
 \\\\  ////
////  \\\\
\\\\  ////
 \\\\////
  \\\\
```

### 4. Teste no Navegador

Abra: **http://localhost:3000/clientes**

Você deve ver:

```json
[
  {
    "id": 1,
    "nome": "João Silva",
    "cpf": "123.456.789-00",
    "telefone": "(11) 98765-4321",
    "email": "joao.silva@email.com"
  },
  ...
]
```

### 5. Abra a Documentação Swagger

1. Vá para: **https://editor.swagger.io**
2. Clique em **File → Import File**
3. Selecione: **openapi.yaml**
4. Pronto! Documentação interativa 🎉

---

## 📡 Primeiros Testes

### No Navegador

```
http://localhost:3000/clientes
http://localhost:3000/imoveis
http://localhost:3000/locacoes
```

### Com curl (Windows 10+)

```cmd
curl http://localhost:3000/clientes
curl http://localhost:3000/imoveis
curl http://localhost:3000/locacoes
```

### Com PowerShell

```powershell
(Invoke-WebRequest -Uri "http://localhost:3000/clientes").Content | ConvertFrom-Json | ConvertTo-Json -Depth 5
```

---

## 🔄 Operações Básicas

### Listar

```
GET http://localhost:3000/clientes
```

### Obter Um

```
GET http://localhost:3000/clientes/1
```

### Criar

```
POST http://localhost:3000/clientes
Body: {
  "nome": "Seu Nome",
  "cpf": "123.456.789-01",
  "telefone": "(11) 98765-4321",
  "email": "seu@email.com"
}
```

### Atualizar

```
PUT http://localhost:3000/clientes/1
Body: {
  "nome": "Nome Atualizado",
  "cpf": "123.456.789-01",
  "telefone": "(11) 99999-9999",
  "email": "novo@email.com"
}
```

### Deletar

```
DELETE http://localhost:3000/clientes/1
```

---

## 📋 Recursos

| Recurso  | URL                              |
| -------- | -------------------------------- |
| Clientes | `http://localhost:3000/clientes` |
| Imóveis  | `http://localhost:3000/imoveis`  |
| Locações | `http://localhost:3000/locacoes` |

---

## 📚 Arquivos Importantes

| Arquivo          | Descrição                 |
| ---------------- | ------------------------- |
| `openapi.yaml`   | Especificação OpenAPI 3.0 |
| `db.json`        | Banco de dados fake       |
| `package.json`   | Configuração do projeto   |
| `README.md`      | Documentação completa     |
| `WINDOWS.md`     | Guia para Windows         |
| `ARQUITETURA.md` | Padrões e boas práticas   |

---

## ✅ Checklist de Implementação

- ✅ Especificação OpenAPI 3.0 completa
- ✅ 3 entidades (Cliente, Imóvel, Locação)
- ✅ Dados fake realistas
- ✅ CRUD para cada entidade
- ✅ Relacionamentos implementados
- ✅ Validações de entrada
- ✅ Códigos HTTP corretos
- ✅ Exemplos em JSON
- ✅ Documentação Swagger
- ✅ JSON Server rodando
- ✅ Guias de teste

---

## 🆘 Problemas Comuns

### "Porta 3000 em uso"

```powershell
npx json-server --watch db.json --port 5000
```

### "npm: comando não encontrado"

- Instale Node.js: https://nodejs.org

### "Permission denied"

- Abra PowerShell como Administrador

### "Não consigo acessar localhost:3000"

- Certifique-se que `npm start` está rodando
- Verifique se a porta 3000 está aberta

---

## 🎯 Próximos Passos

1. ✅ Testar todos os endpoints
2. ✅ Explorar a documentação Swagger
3. ✅ Criar novos registros
4. ✅ Modificar dados existentes
5. ✅ Entender os relacionamentos

---

## 📞 Suporte

Consulte os arquivos:

- `README.md` - Documentação completa
- `WINDOWS.md` - Guia específico Windows
- `ARQUITETURA.md` - Padrões técnicos
- `openapi.yaml` - Especificação oficial

---

**Você está pronto! 🎉 Divirta-se explorando a API!**
