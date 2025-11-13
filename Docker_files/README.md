# 🐳 AgriZen Docker Deployment Guide

## 📋 Prerequisites

- Docker Desktop installed and running
- At least 4GB RAM available for Docker
- Ports 8080, 3344, and 3309 available on your system

## 🚀 Quick Deployment

### Windows
```bash
cd Docker_files
deploy.bat
```

### Linux/Mac
```bash
cd Docker_files
chmod +x deploy.sh
./deploy.sh
```

### Manual Deployment
```bash
cd Docker_files
docker-compose up --build -d
```

## 🌐 Access Points

After successful deployment:

- **Frontend (React)**: http://localhost:3344
- **Backend API**: http://localhost:8080
- **Database**: localhost:3309
- **API Health Check**: http://localhost:8080/actuator/health

## 📊 Service Management

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f db
```

### Check Status
```bash
docker-compose ps
```

### Stop Services
```bash
docker-compose down
```

### Stop and Remove Volumes
```bash
docker-compose down -v
```

## 🔧 Configuration

### Environment Variables
The services are configured via environment variables in `docker-compose.yml`:

- `SPRING_DATASOURCE_URL`: Database connection URL
- `SPRING_DATASOURCE_USERNAME`: Database username
- `SPRING_DATASOURCE_PASSWORD`: Database password
- `SPRING_JPA_HIBERNATE_DDL_AUTO`: Database schema update mode
- `SPRING_PROFILES_ACTIVE`: Spring profile (set to 'docker')

### Database Initialization
The database is automatically initialized with:
- Schema creation (tables: users, farmers, crop_listings)
- Sample data for testing
- Proper indexes for performance

### File Uploads
- Upload directory: `../uploads` (mapped to container)
- Images are persisted across container restarts

## 🐛 Troubleshooting

### Common Issues

1. **Port Already in Use**
   ```bash
   # Check what's using the port
   netstat -ano | findstr :8080
   # Kill the process or change port in docker-compose.yml
   ```

2. **Database Connection Issues**
   ```bash
   # Check if MySQL is ready
   docker-compose logs db
   # Wait for "ready for connections" message
   ```

3. **Frontend Build Failures**
   ```bash
   # Check Node.js build logs
   docker-compose logs frontend
   # Ensure package.json is valid
   ```

4. **Backend Build Failures**
   ```bash
   # Check Maven build logs
   docker-compose logs backend
   # Ensure pom.xml is valid
   ```

### Reset Everything
```bash
# Stop and remove everything
docker-compose down -v --rmi all

# Remove all containers and images
docker system prune -a

# Rebuild from scratch
docker-compose up --build -d
```

## 📁 Project Structure

```
Docker_files/
├── docker-compose.yml      # Main orchestration file
├── Dockerfile.backend      # Backend container definition
├── Dockerfile.frontend     # Frontend container definition
├── nginx.conf              # Nginx configuration
├── deploy.sh               # Linux/Mac deployment script
├── deploy.bat              # Windows deployment script
└── README.md               # This file
```

## 🔄 Development Workflow

1. **Make changes** to your code
2. **Rebuild specific service**:
   ```bash
   docker-compose up --build backend  # Backend only
   docker-compose up --build frontend # Frontend only
   ```
3. **View logs** to debug issues
4. **Test** the application

## 🚀 Production Deployment

For production deployment, consider:

1. **Environment Variables**: Use `.env` file for secrets
2. **SSL/TLS**: Configure HTTPS with certificates
3. **Database**: Use managed database service
4. **Monitoring**: Add health checks and logging
5. **Scaling**: Use Docker Swarm or Kubernetes

## 📞 Support

If you encounter issues:

1. Check the logs: `docker-compose logs -f`
2. Verify all prerequisites are met
3. Ensure ports are available
4. Check Docker Desktop is running
5. Try rebuilding: `docker-compose up --build -d`
