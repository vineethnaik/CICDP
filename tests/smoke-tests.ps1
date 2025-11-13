Param(
  [string]$BaseUrl = "http://localhost:3344"
)

function Write-Step($msg) { Write-Host "`n=== $msg ===" -ForegroundColor Cyan }
function Assert-Ok($resp, $name) {
  if (-not $resp) { throw "No response for $name" }
}

$ErrorActionPreference = 'Stop'

Write-Step "Waiting for backend API ping"
$deadline = (Get-Date).AddSeconds(90)
do {
  try {
    $ping = Invoke-RestMethod -UseBasicParsing -Uri "$BaseUrl/api/auth/ping" -TimeoutSec 5
    if ($ping.ok -eq $true) { break }
  } catch { Start-Sleep -Seconds 2 }
} while ((Get-Date) -lt $deadline)
if (-not $ping -or $ping.ok -ne $true) { throw "Backend API ping failed at $BaseUrl/api/auth/ping" }
Write-Host "Backend API reachable" -ForegroundColor Green

# Data
$buyerEmail = "buyer.test+$(Get-Random)@example.com"
$farmerEmail = "farmer.test+$(Get-Random)@example.com"

Write-Step "Auth: register buyer"
$registerBuyer = Invoke-RestMethod -Method Post -Uri "$BaseUrl/api/auth/register" -ContentType 'application/json' -Body (@{
  name = 'Buyer Test'
  email = $buyerEmail
  password = 'Password@123'
  role = 'BUYER'
} | ConvertTo-Json)
Assert-Ok $registerBuyer "register buyer"
Write-Host "Buyer userId=$($registerBuyer.userId) email=$($registerBuyer.email)"

Write-Step "Auth: register farmer"
$registerFarmer = Invoke-RestMethod -Method Post -Uri "$BaseUrl/api/auth/register" -ContentType 'application/json' -Body (@{
  name = 'Farmer Test'
  email = $farmerEmail
  password = 'Password@123'
  role = 'FARMER'
} | ConvertTo-Json)
Assert-Ok $registerFarmer "register farmer"
Write-Host "Farmer userId=$($registerFarmer.userId) email=$($registerFarmer.email)"

Write-Step "Farmer: create farmer profile"
$farmer = Invoke-RestMethod -Method Post -Uri "$BaseUrl/api/farmers" -ContentType 'application/json' -Body (@{
  name = 'Farmer Test'
  email = $farmerEmail
} | ConvertTo-Json)
Assert-Ok $farmer "create farmer"
Write-Host "Farmer id=$($farmer.id)"

Write-Step "Farmer: get by email"
$farmerByEmail = Invoke-RestMethod -Method Get -Uri "$BaseUrl/api/farmers/by-email?email=$([uri]::EscapeDataString($farmerEmail))"
Assert-Ok $farmerByEmail "farmer by email"
Write-Host "Farmer by email id=$($farmerByEmail.id)"

Write-Step "Crops: add crop listing (multipart)"
$form = @{
  cropName    = 'Wheat'
  cropType    = 'Grain'
  quantity    = '100'
  price       = '250.50'
  harvestDate = (Get-Date).ToString('yyyy-MM-dd')
  location    = 'Test Location'
  description = 'Test listing via smoke test'
}
$addCrop = Invoke-WebRequest -Method Post -Uri "$BaseUrl/api/farmers/$($farmer.id)/crops" -Form $form
if ($addCrop.StatusCode -ne 200) { throw "Add crop failed: $($addCrop.StatusCode) $($addCrop.Content)" }
$crop = $addCrop.Content | ConvertFrom-Json
Write-Host "Crop id=$($crop.id) name=$($crop.cropName)"

Write-Step "Crops: list by farmer"
$cropsByFarmer = Invoke-RestMethod -Method Get -Uri "$BaseUrl/api/farmers/$($farmer.id)/crops"
Assert-Ok $cropsByFarmer "list crops by farmer"
Write-Host "Crops by farmer count=$($cropsByFarmer.Count)"

Write-Step "Crops: list all"
$cropsAll = Invoke-RestMethod -Method Get -Uri "$BaseUrl/api/crops"
Assert-Ok $cropsAll "list all crops"
Write-Host "All crops count=$($cropsAll.Count)"

Write-Step "Users: get user by email"
$userByEmail = Invoke-RestMethod -Method Get -Uri "$BaseUrl/api/users/by-email?email=$([uri]::EscapeDataString($farmerEmail))"
Assert-Ok $userByEmail "user by email"
Write-Host "UserDto id=$($userByEmail.id) role=$($userByEmail.role)"

Write-Step "Payment: create test payment"
$payment = Invoke-RestMethod -Method Post -Uri "$BaseUrl/payment" -ContentType 'application/json' -Body (@{
  payer = $buyerEmail
  amount = 100.00
  reference = "TEST-$(Get-Random)"
} | ConvertTo-Json)
Assert-Ok $payment "payment"
Write-Host "Payment id=$($payment.id)"

Write-Host "`nAll smoke tests passed." -ForegroundColor Green