@echo off
REM AgriZen Docker Deployment Script for Windows

echo 🚀 Starting AgriZen Docker Deployment...

REM Stop any existing containers
echo 🛑 Stopping existing containers...
docker-compose down

REM Build and start services
echo 🔨 Building and starting services...
docker-compose up --build -d

REM Wait for services to be ready
echo ⏳ Waiting for services to start...
timeout /t 30 /nobreak >nul

REM Check service health
echo 🏥 Checking service health...
docker-compose ps

REM Show logs
echo 📋 Recent logs:
docker-compose logs --tail=20

echo ✅ Deployment complete!
echo 🌐 Frontend: http://localhost:3344
echo 🔧 Backend API: http://localhost:8080
echo 🗄️ Database: localhost:3309
echo.
echo 📊 To view logs: docker-compose logs -f
echo 🛑 To stop: docker-compose down

pause
