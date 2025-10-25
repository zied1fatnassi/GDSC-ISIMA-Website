# GDSC ISI Mahdia Community Platform

A comprehensive web platform for the Google Developer Student Club at ISI Mahdia, built with modern web technologies to foster community engagement, project collaboration, and skill development.

## 🚀 Features

### 🎯 Core Modules
- **Dashboard**: Personalized overview with upcoming events, quick actions, and activity feed
- **Events Management**: Comprehensive event system with RSVP, QR code check-in, and calendar integration
- **Projects & Teams**: Project showcase with team collaboration and join requests
- **Learning Hub**: Structured learning tracks with quizzes and progress tracking
- **Hackathon Module**: Submission platform with peer voting and results display
- **Community Forum**: Threaded discussions with mentor matching and real-time chat
- **Member Directory**: Searchable member profiles with skill-based filtering
- **Admin Panel**: Robust backend management for users, events, and content moderation
- **Gallery**: Multimedia showcase for events and activities
- **Gamification**: Badge system, points tracking, and leaderboard

### 🔧 Technical Features
- **Authentication**: OAuth-based Google sign-in with NextAuth.js
- **Database**: PostgreSQL with Prisma ORM for type-safe database operations
- **Real-time**: Socket.io integration for live chat and notifications
- **File Upload**: Secure image and video handling with Sharp optimization
- **API Integration**: Google Calendar sync and GitHub project linking
- **Testing**: Comprehensive test suite with Jest and React Testing Library
- **Responsive**: Mobile-first design with Tailwind CSS

## 🛠️ Tech Stack

### Frontend
- **Framework**: Next.js 14 (App Router)
- **Styling**: Tailwind CSS with Google Design System colors
- **UI Components**: Headless UI + Heroicons
- **Animations**: Framer Motion
- **State Management**: React Query
- **Forms**: React Hook Form with Zod validation

### Backend
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Authentication**: NextAuth.js
- **API**: Next.js API Routes
- **File Storage**: Local storage with Sharp processing
- **Email**: Nodemailer with Gmail SMTP

### Development
- **Language**: TypeScript
- **Package Manager**: npm
- **Linting**: ESLint + Prettier
- **Testing**: Jest + React Testing Library
- **Version Control**: Git

## 📦 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/gdsc-isi-mahdia/website.git
   cd gdsc-website
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env.local
   ```
   Configure your environment variables in `.env.local`:
   ```bash
   # Database Configuration
   DATABASE_URL="postgresql://postgres:password@localhost:5432/gdsc_db"
   
   # NextAuth Configuration
   NEXTAUTH_URL="http://localhost:3000"
   NEXTAUTH_SECRET="your-nextauth-secret-key-minimum-32-characters-long"
   
   # Google OAuth Configuration
   GOOGLE_CLIENT_ID="your-google-client-id"
   GOOGLE_CLIENT_SECRET="your-google-client-secret"
   ```

4. **Set up the database**
   ```bash
   # Generate Prisma client
   npx prisma generate
   
   # Push schema to database
   npx prisma db push
   
   # (Optional) Seed the database
   npx prisma db seed
   ```

5. **Run the development server**
   ```bash
   npm run dev
   ```

6. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

## 🏗️ Project Structure

```
gdsc-website/
├── app/                    # Next.js App Router pages
│   ├── api/               # API routes
│   │   ├── auth/          # Authentication endpoints
│   │   ├── events/        # Event management API
│   │   └── health/        # Health check endpoint
│   ├── auth/              # Authentication pages
│   ├── events/            # Event pages
│   ├── projects/          # Project pages
│   ├── globals.css        # Global styles
│   ├── layout.tsx         # Root layout
│   └── page.tsx           # Home page
├── components/            # Reusable React components
│   ├── dashboard/         # Dashboard components
│   ├── events/            # Event components
│   ├── icons/             # Custom icons
│   ├── projects/          # Project components
│   ├── providers/         # Context providers
│   └── ui/                # Base UI components
├── lib/                   # Utility libraries
│   ├── auth.ts            # Authentication configuration
│   ├── env.ts             # Environment validation
│   └── prisma.ts          # Database client
├── prisma/                # Database schema
│   ├── schema.prisma      # Main database schema
│   └── schema-sqlite.prisma # SQLite version (legacy)
├── public/                # Static assets
│   └── uploads/           # File uploads directory
├── scripts/               # Build and deployment scripts
├── types/                 # TypeScript type definitions
├── .github/               # GitHub Actions workflows
├── .env.example           # Environment variables template
├── docker-compose.yml     # Docker Compose configuration
├── Dockerfile             # Docker configuration
├── jest.config.js         # Jest testing configuration
├── next.config.js         # Next.js configuration
├── package.json           # Dependencies and scripts
├── tailwind.config.js     # Tailwind CSS configuration
└── tsconfig.json          # TypeScript configuration
```

## 🎨 Design System

The platform follows Google's Material Design principles with a custom color palette:

- **Primary**: Google Blue (#4285F4)
- **Secondary**: Google Green (#0F9D58)
- **Accent**: Google Yellow (#F4B400)
- **Purple**: Google Purple (#9C27B0)
- **Red**: Google Red (#EA4335)

### Typography
- **Primary**: Google Sans
- **Monospace**: Roboto Mono
- **Fallback**: System fonts

## 🧪 Testing

Run the test suite:
```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Generate coverage report
npm run test:coverage
```

## 🔧 Development Setup

### Prerequisites
- Node.js 18.x or higher
- PostgreSQL 15+ (or use Docker)
- npm or yarn package manager

### Quick Start with Docker
```bash
# Start the development environment
docker-compose up -d

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env.local

# Run database migrations
npx prisma db push

# Start development server
npm run dev
```

### Database Setup Options

**Option 1: Local PostgreSQL**
```bash
# Install PostgreSQL locally
# Create database: gdsc_db
# Update DATABASE_URL in .env.local
```

**Option 2: Docker PostgreSQL**
```bash
# Use the provided docker-compose.yml
docker-compose up -d db
```

**Option 3: Cloud Database**
- Use services like Vercel Postgres, Supabase, or PlanetScale
- Update DATABASE_URL in your environment variables

## 📚 API Documentation

### Authentication Endpoints
- `POST /api/auth/signin` - User sign-in
- `POST /api/auth/signout` - User sign-out
- `GET /api/auth/session` - Get current session

### Event Endpoints
- `GET /api/events` - List all events
- `POST /api/events` - Create new event
- `GET /api/events/[id]` - Get event details
- `POST /api/events/[id]/rsvp` - RSVP to event

### Project Endpoints
- `GET /api/projects` - List all projects
- `POST /api/projects` - Create new project
- `GET /api/projects/[id]` - Get project details
- `POST /api/projects/[id]/join` - Request to join project

## 🚀 Deployment

### Production Build
```bash
npm run build
npm start
```

### Environment Setup
1. Set production environment variables
2. Configure production database
3. Set up domain and SSL
4. Configure email service
5. Set up file storage (AWS S3 recommended for production)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow TypeScript best practices
- Write tests for new features
- Use conventional commit messages
- Follow the established code style
- Update documentation as needed

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Google Developer Student Clubs program
- ISI Mahdia community
- All contributors and maintainers
- Open source community

## 📞 Contact

- **GDSC ISI Mahdia**: [gdsc@isi-mahdia.tn](mailto:gdsc@isi-mahdia.tn)
- **GitHub Issues**: [Report issues here](https://github.com/gdsc-isi-mahdia/website/issues)
- **Discord**: Join our community server

---

Built with ❤️ by the GDSC ISI Mahdia team
