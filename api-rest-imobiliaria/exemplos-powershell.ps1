# Script PowerShell - Exemplos de Requisições
# Certifique-se que JSON Server está rodando: npm start

$ApiUrl = "http://localhost:3000"

Write-Host "===== API SISTEMA IMOBILIÁRIO - EXEMPLOS POWERSHELL =====" -ForegroundColor Cyan
Write-Host ""

# ============= CLIENTES =============
Write-Host "### CLIENTES ###" -ForegroundColor Yellow

Write-Host ""
Write-Host "1. Listar todos os clientes:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/clientes" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "2. Obter cliente com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/clientes/1" -Method Get | ConvertFrom-Json | ConvertTo-Json'
Write-Host ""

Write-Host "3. Criar novo cliente:" -ForegroundColor Green
Write-Host @'
$cliente = @{
    nome = "Lucas Martins"
    cpf = "555.666.777-88"
    telefone = "(47) 98888-7777"
    email = "lucas.martins@email.com"
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/clientes" `
    -Method Post `
    -Headers @{"Content-Type"="application/json"} `
    -Body $cliente | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "4. Atualizar cliente com ID 1:" -ForegroundColor Green
Write-Host @'
$cliente = @{
    nome = "João Silva Atualizado"
    cpf = "123.456.789-00"
    telefone = "(11) 99999-9999"
    email = "joao.novo@email.com"
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/clientes/1" `
    -Method Put `
    -Headers @{"Content-Type"="application/json"} `
    -Body $cliente | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "5. Deletar cliente com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/clientes/1" -Method Delete'
Write-Host ""

# ============= IMÓVEIS =============
Write-Host "### IMÓVEIS ###" -ForegroundColor Yellow

Write-Host ""
Write-Host "1. Listar todos os imóveis:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/imoveis" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "2. Listar imóveis disponíveis:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/imoveis?disponivel=true" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "3. Listar apenas apartamentos:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/imoveis?tipo=apartamento" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "4. Obter imóvel com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/imoveis/1" -Method Get | ConvertFrom-Json | ConvertTo-Json'
Write-Host ""

Write-Host "5. Criar novo imóvel:" -ForegroundColor Green
Write-Host @'
$imovel = @{
    endereco = "Rua Nova, 789 - Salvador, BA"
    tipo = "casa"
    valorAluguel = 3500.00
    disponivel = $true
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/imoveis" `
    -Method Post `
    -Headers @{"Content-Type"="application/json"} `
    -Body $imovel | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "6. Atualizar imóvel com ID 1:" -ForegroundColor Green
Write-Host @'
$imovel = @{
    endereco = "Rua das Flores, 123 - Apto 101 - São Paulo, SP"
    tipo = "apartamento"
    valorAluguel = 2700.00
    disponivel = $false
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/imoveis/1" `
    -Method Put `
    -Headers @{"Content-Type"="application/json"} `
    -Body $imovel | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "7. Deletar imóvel com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/imoveis/1" -Method Delete'
Write-Host ""

# ============= LOCAÇÕES =============
Write-Host "### LOCAÇÕES ###" -ForegroundColor Yellow

Write-Host ""
Write-Host "1. Listar todas as locações:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/locacoes" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "2. Listar locações do cliente 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/locacoes?clienteId=1" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "3. Listar locações do imóvel 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/locacoes?imovelId=1" -Method Get | ConvertFrom-Json | ConvertTo-Json -Depth 5'
Write-Host ""

Write-Host "4. Obter locação com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/locacoes/1" -Method Get | ConvertFrom-Json | ConvertTo-Json'
Write-Host ""

Write-Host "5. Criar nova locação:" -ForegroundColor Green
Write-Host @'
$locacao = @{
    dataInicio = "2024-06-01"
    dataFim = "2025-06-01"
    valorMensal = 3200.00
    clienteId = 4
    imovelId = 5
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/locacoes" `
    -Method Post `
    -Headers @{"Content-Type"="application/json"} `
    -Body $locacao | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "6. Atualizar locação com ID 1:" -ForegroundColor Green
Write-Host @'
$locacao = @{
    dataInicio = "2024-01-15"
    dataFim = "2025-06-15"
    valorMensal = 2600.00
    clienteId = 1
    imovelId = 1
} | ConvertTo-Json

Invoke-WebRequest -Uri "$ApiUrl/locacoes/1" `
    -Method Put `
    -Headers @{"Content-Type"="application/json"} `
    -Body $locacao | ConvertFrom-Json | ConvertTo-Json
'@
Write-Host ""

Write-Host "7. Deletar locação com ID 1:" -ForegroundColor Green
Write-Host 'Invoke-WebRequest -Uri "$ApiUrl/locacoes/1" -Method Delete'
Write-Host ""

Write-Host "===== FIM DOS EXEMPLOS =====" -ForegroundColor Cyan
Write-Host ""
Write-Host "Dica: Copie e cole qualquer comando acima em seu PowerShell para testar a API!" -ForegroundColor Magenta
Write-Host "      Certifique-se que o JSON Server está rodando (npm start)" -ForegroundColor Magenta
