#!/bin/bash
# Script de Exemplos - Requisições cURL para API Sistema Imobiliário
# Certifique-se que JSON Server está rodando: npm start

API_URL="http://localhost:3000"

echo "===== API SISTEMA IMOBILIÁRIO - EXEMPLOS cURL ====="
echo ""

# ============= CLIENTES =============
echo "### CLIENTES ###"
echo ""

echo "1. Listar todos os clientes:"
echo "curl -X GET $API_URL/clientes"
echo ""

echo "2. Obter cliente com ID 1:"
echo "curl -X GET $API_URL/clientes/1"
echo ""

echo "3. Criar novo cliente:"
echo "curl -X POST $API_URL/clientes \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"nome\": \"Lucas Martins\","
echo "    \"cpf\": \"555.666.777-88\","
echo "    \"telefone\": \"(47) 98888-7777\","
echo "    \"email\": \"lucas.martins@email.com\""
echo "  }'"
echo ""

echo "4. Atualizar cliente com ID 1:"
echo "curl -X PUT $API_URL/clientes/1 \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"nome\": \"João Silva Atualizado\","
echo "    \"cpf\": \"123.456.789-00\","
echo "    \"telefone\": \"(11) 99999-9999\","
echo "    \"email\": \"joao.novo@email.com\""
echo "  }'"
echo ""

echo "5. Deletar cliente com ID 1:"
echo "curl -X DELETE $API_URL/clientes/1"
echo ""

# ============= IMÓVEIS =============
echo "### IMÓVEIS ###"
echo ""

echo "1. Listar todos os imóveis:"
echo "curl -X GET $API_URL/imoveis"
echo ""

echo "2. Listar imóveis disponíveis:"
echo "curl -X GET '$API_URL/imoveis?disponivel=true'"
echo ""

echo "3. Listar apenas apartamentos:"
echo "curl -X GET '$API_URL/imoveis?tipo=apartamento'"
echo ""

echo "4. Obter imóvel com ID 1:"
echo "curl -X GET $API_URL/imoveis/1"
echo ""

echo "5. Criar novo imóvel:"
echo "curl -X POST $API_URL/imoveis \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"endereco\": \"Rua Nova, 789 - Salvador, BA\","
echo "    \"tipo\": \"casa\","
echo "    \"valorAluguel\": 3500.00,"
echo "    \"disponivel\": true"
echo "  }'"
echo ""

echo "6. Atualizar imóvel com ID 1:"
echo "curl -X PUT $API_URL/imoveis/1 \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"endereco\": \"Rua das Flores, 123 - Apto 101 - São Paulo, SP\","
echo "    \"tipo\": \"apartamento\","
echo "    \"valorAluguel\": 2700.00,"
echo "    \"disponivel\": false"
echo "  }'"
echo ""

echo "7. Deletar imóvel com ID 1:"
echo "curl -X DELETE $API_URL/imoveis/1"
echo ""

# ============= LOCAÇÕES =============
echo "### LOCAÇÕES ###"
echo ""

echo "1. Listar todas as locações:"
echo "curl -X GET $API_URL/locacoes"
echo ""

echo "2. Listar locações do cliente 1:"
echo "curl -X GET '$API_URL/locacoes?clienteId=1'"
echo ""

echo "3. Listar locações do imóvel 1:"
echo "curl -X GET '$API_URL/locacoes?imovelId=1'"
echo ""

echo "4. Obter locação com ID 1:"
echo "curl -X GET $API_URL/locacoes/1"
echo ""

echo "5. Criar nova locação:"
echo "curl -X POST $API_URL/locacoes \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"dataInicio\": \"2024-06-01\","
echo "    \"dataFim\": \"2025-06-01\","
echo "    \"valorMensal\": 3200.00,"
echo "    \"clienteId\": 4,"
echo "    \"imovelId\": 5"
echo "  }'"
echo ""

echo "6. Atualizar locação com ID 1:"
echo "curl -X PUT $API_URL/locacoes/1 \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{"
echo "    \"dataInicio\": \"2024-01-15\","
echo "    \"dataFim\": \"2025-06-15\","
echo "    \"valorMensal\": 2600.00,"
echo "    \"clienteId\": 1,"
echo "    \"imovelId\": 1"
echo "  }'"
echo ""

echo "7. Deletar locação com ID 1:"
echo "curl -X DELETE $API_URL/locacoes/1"
echo ""

echo "===== FIM DOS EXEMPLOS ====="
echo ""
echo "Dica: Copie e cole qualquer comando acima em seu terminal para testar a API!"
echo "      Certifique-se que o JSON Server está rodando (npm start)"
