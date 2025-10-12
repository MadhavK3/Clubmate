# 🚀 Hacktopia Backend - Render Deployment Checklist

## ✅ Files Created/Updated

- [x] `render.yaml` - Render deployment configuration
- [x] `Procfile` - Alternative deployment method
- [x] `runtime.txt` - Python version specification
- [x] `requirements.txt` - Fixed merge conflicts and dependencies
- [x] `env.template` - Environment variables template
- [x] `DEPLOYMENT.md` - Comprehensive deployment guide
- [x] `app/main.py` - Updated API title and health check

## 🔧 Deployment Steps

### 1. Prepare Your Repository
```bash
# Commit all changes
git add .
git commit -m "Add Render deployment configuration"
git push origin main
```

### 2. Set Up Render Account
1. Go to [render.com](https://render.com)
2. Sign up/Login with GitHub
3. Connect your repository

### 3. Create Web Service
1. Click "New +" → "Web Service"
2. Connect your GitHub repository
3. Render will automatically detect the `render.yaml` file
4. Or manually configure:
   - **Name**: `hacktopia-backend`
   - **Environment**: `Python`
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `uvicorn app.main:app --host 0.0.0.0 --port $PORT`

### 4. Set Environment Variables
In Render dashboard, add these environment variables:

| Variable | Description | Example |
|----------|-------------|---------|
| `SUPABASE_URL` | Your Supabase project URL | `https://your-project.supabase.co` |
| `SUPABASE_KEY` | Supabase anon key | `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...` |
| `GEMINI_API_KEY` | Google Gemini API key | `AIzaSyB...` |
| `DATABASE_URL` | Database URL (optional) | `postgresql://...` |

### 5. Deploy
1. Click "Create Web Service"
2. Render will build and deploy automatically
3. Your API will be available at: `https://your-app-name.onrender.com`

## 🔍 Testing Your Deployment

### Health Check
```bash
curl https://your-app-name.onrender.com/health
# Expected: {"status": "healthy", "message": "Hacktopia API is running!"}
```

### API Documentation
Visit: `https://your-app-name.onrender.com/docs`

### Root Endpoint
```bash
curl https://your-app-name.onrender.com/
# Expected: {"message": "Hacktopia API is running!"}
```

## 🛠️ Troubleshooting

### Common Issues:
1. **Build Fails**: Check `requirements.txt` for conflicts
2. **Runtime Error**: Verify environment variables are set
3. **Import Error**: Ensure all modules are properly structured
4. **Port Error**: Make sure using `$PORT` environment variable

### Debug Steps:
1. Check Render build logs
2. Verify environment variables in dashboard
3. Test locally with same environment variables
4. Check Python version compatibility

## 📝 Notes

- **Free Tier**: Render free tier has limitations (sleeps after inactivity)
- **Custom Domain**: Can be added in Render dashboard
- **Auto-Deploy**: Enabled for main branch
- **Health Check**: Configured to use `/` endpoint

## 🔗 Useful Links

- [Render Documentation](https://render.com/docs)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)
- [Environment Variables Guide](https://render.com/docs/environment-variables)
