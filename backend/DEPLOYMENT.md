# Hacktopia Backend - Render Deployment Guide

## Environment Variables Required

Set these environment variables in your Render dashboard:

### Required Variables:
- `SUPABASE_URL`: Your Supabase project URL (e.g., https://your-project.supabase.co)
- `SUPABASE_KEY`: Your Supabase anon/public key
- `GEMINI_API_KEY`: Your Google Gemini API key

### Optional Variables:
- `DATABASE_URL`: Your database connection string (if using external database)

## Deployment Steps

1. **Connect Repository**: Connect your GitHub repository to Render
2. **Create Web Service**: Use the `render.yaml` configuration
3. **Set Environment Variables**: Add the required environment variables in Render dashboard
4. **Deploy**: Render will automatically build and deploy your application

## Local Development

To run locally:
```bash
# Install dependencies
pip install -r requirements.txt

# Create .env file with your credentials
echo "SUPABASE_URL=your_supabase_url" > .env
echo "SUPABASE_KEY=your_supabase_key" >> .env
echo "GEMINI_API_KEY=your_gemini_api_key" >> .env

# Run the server
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## API Endpoints

- **Root**: `GET /` - Health check
- **API Docs**: `GET /docs` - Swagger UI documentation
- **Auth**: `POST /auth/*` - Authentication endpoints
- **Users**: `GET/POST /users/*` - User management
- **Clubs**: `GET/POST /clubs/*` - Club management
- **Tasks**: `GET/POST /tasks/*` - Task management

## Troubleshooting

If deployment fails:
1. Check that all environment variables are set
2. Verify Python version compatibility
3. Check build logs in Render dashboard
4. Ensure all dependencies are in requirements.txt
