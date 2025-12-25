# Automation Script to launch all Microservices and Frontend in parallel

Write-Host "🚀 Démarrage de l'écosystème Luxe.IO..." -ForegroundColor Cyan

# 1. Config Server (Critique - doit démarrer en premier)
Write-Host "📦 Lancement du Config Server..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "mvn -pl config-server spring-boot:run"
Start-Sleep -Seconds 15

# 2. Eureka Server
Write-Host "🔍 Lancement du Service Discovery (Eureka)..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "mvn -pl eureka-server spring-boot:run"
Start-Sleep -Seconds 10

# 3. Services Backend
$services = @("product-service", "order-service", "payment-service", "notification-service", "api-gateway", "front-service")

foreach ($service in $services) {
    Write-Host "⚡ Lancement de $service..." -ForegroundColor Green
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "mvn -pl $service spring-boot:run"
}

# 4. Frontend Angular
Write-Host "🎨 Lancement du Frontend Angular..." -ForegroundColor Blue
Start-Process powershell -ArgumentList "-NoExit", "-WorkingDirectory", "$PSScriptRoot\frontend", "-Command", "npm start"

Write-Host "✅ Tous les services ont été lancés dans des terminaux séparés." -ForegroundColor Cyan
Write-Host "⚠️  Note : Assurez-vous que les ports ne sont pas déjà utilisés avant de relancer." -ForegroundColor Gray
