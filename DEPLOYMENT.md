# Deployment Guide

This guide covers deploying the GDSC ISI Mahdia website to various platforms.

## 🚀 Quick Deploy Options

### Vercel (Recommended)
1. **Connect Repository**
   ```bash
   # Install Vercel CLI
   npm i -g vercel
   
   # Deploy
   vercel
   ```

2. **Environment Variables**
   - Set all variables from `.env.example` in Vercel dashboard
   - Configure database connection
   - Add OAuth credentials

3. **Database Setup**
   - Use Vercel Postgres or external PostgreSQL
   - Run `npx prisma db push` after deployment

### Netlify
1. **Build Settings**
   - Build command: `npm run build`
   - Publish directory: `.next`
   - Node version: 18+

2. **Environment Variables**
   - Add all required environment variables
   - Set `NEXTAUTH_URL` to your Netlify domain

### Docker
```bash
# Build image
docker build -t gdsc-website .

# Run container
docker run -p 3000:3000 --env-file .env.local gdsc-website
```

## 📋 Prerequisites

### Environment Variables
Required variables for production:
```bash
# Database
DATABASE_URL="postgresql://..."

# Authentication
NEXTAUTH_URL="https://yourdomain.com"
NEXTAUTH_SECRET="your-secret-key"
GOOGLE_CLIENT_ID="your-google-client-id"
GOOGLE_CLIENT_SECRET="your-google-client-secret"

# Email
EMAIL_HOST="smtp.gmail.com"
EMAIL_PORT=587
EMAIL_USER="your-email@gmail.com"
EMAIL_PASS="your-app-password"

# File Upload
UPLOAD_DIR="./public/uploads"
MAX_FILE_SIZE=10485760

# APIs
GITHUB_API_TOKEN="your-github-token"
GOOGLE_CALENDAR_API_KEY="your-google-calendar-api-key"
```

### Database Setup
1. **PostgreSQL Database**
   - Create database in PostgreSQL
   - Update `DATABASE_URL` in environment
   - Run migrations: `npx prisma db push`

2. **Cloud Options**
   - **Vercel Postgres**: Easiest integration
   - **Supabase**: Free tier available
   - **PlanetScale**: MySQL-compatible
   - **Railway**: Simple PostgreSQL hosting

## 🔧 Platform-Specific Setup

### Vercel Deployment
```bash
# Install Vercel CLI
npm i -g vercel

# Login
vercel login

# Deploy project
vercel --prod

# Set environment variables
vercel env add DATABASE_URL
vercel env add NEXTAUTH_SECRET
vercel env add GOOGLE_CLIENT_ID
vercel env add GOOGLE_CLIENT_SECRET
```

### Netlify Deployment
1. **Create netlify.toml**
```toml
[build]
  command = "npm run build"
  publish = ".next"

[build.environment]
  NODE_VERSION = "18"

[[redirects]]
  from = "/api/*"
  to = "/.netlify/functions/:splat"
  status = 200
```

2. **Deploy via Git**
   - Connect repository to Netlify
   - Configure build settings
   - Add environment variables

### AWS Deployment
1. **EC2 Setup**
```bash
# SSH into EC2 instance
ssh -i your-key.pem ec2-user@your-ec2-ip

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clone and setup
git clone https://github.com/your-repo/gdsc-website.git
cd gdsc-website
npm install
npm run build
npm start
```

2. **Use PM2 for process management**
```bash
# Install PM2
npm install -g pm2

# Start application
pm2 start npm --name "gdsc-website" -- start

# Save PM2 configuration
pm2 save
pm2 startup
```

## 🔒 Security Considerations

### SSL/HTTPS
- Always use HTTPS in production
- Configure SSL certificates
- Update `NEXTAUTH_URL` to use HTTPS

### Environment Security
- Never commit `.env.local` to version control
- Use strong secrets for `NEXTAUTH_SECRET`
- Rotate API keys regularly
- Use read-only database credentials when possible

### Database Security
- Enable database SSL
- Use connection pooling
- Set up proper user permissions
- Regular backups

## 📊 Monitoring and Logging

### Application Monitoring
```bash
# Install monitoring tools
npm install @sentry/nextjs

# Configure Sentry
# sentry.client.config.js
import * as Sentry from '@sentry/nextjs'

Sentry.init({
  dsn: 'your-sentry-dsn',
})
```

### Performance Monitoring
- Use Vercel Analytics (if on Vercel)
- Set up Google Analytics
- Monitor Core Web Vitals
- Track error rates

## 🔄 CI/CD Pipeline

### GitHub Actions
Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '18'
        cache: 'npm'
    
    - name: Install dependencies
      run: npm ci
    
    - name: Run tests
      run: npm test
    
    - name: Build application
      run: npm run build
      env:
        NEXTAUTH_SECRET: ${{ secrets.NEXTAUTH_SECRET }}
        DATABASE_URL: ${{ secrets.DATABASE_URL }}
    
    - name: Deploy to Vercel
      uses: amondnet/vercel-action@v20
      with:
        vercel-token: ${{ secrets.VERCEL_TOKEN }}
        vercel-org-id: ${{ secrets.ORG_ID }}
        vercel-project-id: ${{ secrets.PROJECT_ID }}
```

## 🐛 Troubleshooting

### Common Issues

1. **Build Failures**
   - Check Node.js version (requires 18+)
   - Verify all dependencies are installed
   - Check environment variables

2. **Database Connection Issues**
   - Verify `DATABASE_URL` format
   - Check database accessibility
   - Ensure SSL is configured properly

3. **Authentication Issues**
   - Verify `NEXTAUTH_URL` matches deployment domain
   - Check Google OAuth configuration
   - Ensure redirect URLs are correct

4. **Performance Issues**
   - Enable Next.js Image optimization
   - Configure proper caching
   - Monitor bundle size

### Debug Mode
```bash
# Enable debug logging
DEBUG=* npm run dev

# Check build output
npm run build -- --debug

# Analyze bundle size
npm install @next/bundle-analyzer
npx next build --analyze
```

## 📈 Scaling Considerations

### Database Scaling
- Use read replicas for high traffic
- Implement connection pooling
- Consider database sharding for large datasets

### Application Scaling
- Use CDN for static assets
- Implement proper caching strategies
- Consider serverless functions for API routes

### Monitoring Scaling
- Set up alerting for error rates
- Monitor response times
- Track resource usage

## 🎯 Production Checklist

### Pre-Deployment
- [ ] All tests passing
- [ ] Environment variables configured
- [ ] Database migrations applied
- [ ] SSL certificates installed
- [ ] Domain configured
- [ ] Monitoring set up
- [ ] Backup strategy implemented

### Post-Deployment
- [ ] Verify all functionality works
- [ ] Check authentication flow
- [ ] Test database connections
- [ ] Monitor error logs
- [ ] Check performance metrics
- [ ] Update documentation

---

For additional support, please refer to the [README.md](README.md) or create an issue in the repository.
