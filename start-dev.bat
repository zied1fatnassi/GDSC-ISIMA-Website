@echo off
echo Starting GDSC Website Development Server...
echo.

REM Set environment variables
set DATABASE_URL=file:./dev.db
set NEXTAUTH_URL=http://localhost:3000
set NEXTAUTH_SECRET=development-secret-key-change-in-production
set GOOGLE_CLIENT_ID=your-google-client-id
set GOOGLE_CLIENT_SECRET=your-google-client-secret

echo Environment variables set:
echo - DATABASE_URL: %DATABASE_URL%
echo - NEXTAUTH_URL: %NEXTAUTH_URL%
echo - NEXTAUTH_SECRET: [HIDDEN]
echo.

echo Starting Next.js development server...
npm run dev
