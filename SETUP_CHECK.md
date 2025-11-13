# Frontend & Backend Setup Verification Guide

## ✅ Issues Fixed

### 1. **Material-UI Installation** ✅
- **Problem**: `package.json` had incorrect `"mui": "^0.0.1"` instead of proper Material-UI packages
- **Fixed**: Added proper Material-UI dependencies:
  - `@mui/material`: ^5.15.0
  - `@mui/icons-material`: ^5.15.0
  - `@emotion/react`: ^11.11.1
  - `@emotion/styled`: ^11.11.0

### 2. **CORS Configuration** ✅
- **Problem**: CORS only allowed port 3000, missing port 3344 (Docker frontend)
- **Fixed**: Added support for:
  - `http://localhost:3344`
  - `http://127.0.0.1:3344`
  - Added `/uploads/**` endpoint for image serving
  - Added `/payment` endpoint

## 📋 Setup Instructions

### Frontend Setup

1. **Install Dependencies**
   ```bash
   cd Frontend
   npm install
   ```

2. **Verify Material-UI Installation**
   ```bash
   npm list @mui/material @mui/icons-material
   ```
   Should show installed versions, not "(empty)"

3. **Start Development Server**
   ```bash
   npm start
   ```
   Frontend will run on `http://localhost:3000`

### Backend Setup

1. **Verify Database Connection**
   - Ensure MySQL is running
   - Database name: `agrigrow` (as per docker-compose.yml)
   - Default credentials: `root/root`
   - Port: `3306` (or `3309` if using Docker)

2. **Update application.properties** (if needed)
   - Check `Backend/backend/src/main/resources/application.properties`
   - Verify database URL matches your setup

3. **Build and Run**
   ```bash
   cd Backend/backend
   mvn clean install
   mvn spring-boot:run
   ```
   Backend will run on `http://localhost:8080`

### Docker Setup (Alternative)

1. **Start All Services**
   ```bash
   cd Docker_files
   docker-compose up --build -d
   ```

2. **Access Points**
   - Frontend: `http://localhost:3344`
   - Backend API: `http://localhost:8080`
   - Database: `localhost:3309`

## 🔍 Verification Checklist

### Frontend Checks
- [ ] Material-UI packages installed (`npm list @mui/material`)
- [ ] No console errors when running `npm start`
- [ ] ProductsPage loads without errors
- [ ] NavBar displays correctly with gradient
- [ ] Product cards show hover animations
- [ ] Rating stars display correctly
- [ ] Filters sidebar works
- [ ] API calls to backend succeed (check Network tab)

### Backend Checks
- [ ] Spring Boot application starts without errors
- [ ] Database connection successful
- [ ] CORS headers present in response (check Network tab)
- [ ] API endpoints accessible:
  - `GET /api/crops` - Returns crop listings
  - `GET /api/auth/ping` - Health check
  - `POST /api/auth/register` - User registration
  - `POST /api/auth/login` - User login

### Integration Checks
- [ ] Frontend can fetch crops from `/api/crops`
- [ ] Images load correctly from `/uploads/` path
- [ ] No CORS errors in browser console
- [ ] Authentication endpoints work
- [ ] Product cards display data from backend

## 🐛 Common Issues & Solutions

### Issue: Material-UI Components Not Rendering
**Solution**: 
```bash
cd Frontend
npm install @mui/material @mui/icons-material @emotion/react @emotion/styled
```

### Issue: CORS Errors
**Solution**: 
- Verify backend CORS config includes your frontend URL
- Check browser console for specific CORS error
- Ensure backend is running on correct port

### Issue: API Calls Failing
**Solution**:
- Check `REACT_APP_API_BASE_URL` environment variable
- Verify backend is running
- Check Network tab for request/response details

### Issue: Images Not Loading
**Solution**:
- Verify image URLs are correct
- Check if `/uploads/` endpoint is accessible
- Ensure backend serves static files from uploads directory

## 🧪 Testing

Run the smoke tests to verify everything works:
```powershell
cd tests
.\smoke-tests.ps1 -BaseUrl "http://localhost:3344"
```

Or for local development:
```powershell
.\smoke-tests.ps1 -BaseUrl "http://localhost:3000"
```

## 📝 Notes

- Frontend uses Poppins/Inter fonts from Google Fonts
- Backend uses Spring Boot 3.3.4 with Java 21
- Database: MySQL 8.0
- Default API base URL: `/api` (proxied through Nginx in Docker)

