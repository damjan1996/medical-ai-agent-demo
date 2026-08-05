# AI Pharmacy Assistant

An intelligent pharmacy assistant powered by AI that helps customers with medication information, stock availability, and drug interactions through text and voice interfaces.

Reference implementation of a production-grade conversational AI agent for the healthcare
sector — demonstrating tool-calling, strict policy enforcement, multi-channel delivery
(voice and chat), and multilingual support.

## Features

- **AI-Powered Chat** - Natural language conversations using Anthropic Claude
- **Voice Interface** - Speech-to-text and text-to-speech with Deepgram
- **Multi-Language Support** - English, German, and Hebrew (with RTL support)
- **Medication Database** - Comprehensive drug information and stock checking
- **Drug Interaction Checker** - Identify potential medication interactions
- **Alternative Suggestions** - Find equivalent medications with same active ingredients
- **Pharmacist Handoff** - Seamless transfer to human pharmacist for complex queries
- **Admin Dashboard** - Monitor conversations and manage customer interactions
- **Conversation History** - Persistent chat sessions with PostgreSQL

## Tech Stack

- **Framework**: [Next.js 14](https://nextjs.org/) with App Router
- **Language**: TypeScript
- **Database**: [Prisma](https://www.prisma.io/) + [PostgreSQL](https://www.postgresql.org/)
- **AI**: [Anthropic Claude](https://anthropic.com/)
- **Voice**: [Deepgram](https://deepgram.com/) + [ElevenLabs](https://elevenlabs.io/)
- **Email**: [Brevo](https://www.brevo.com/)
- **Styling**: [Tailwind CSS](https://tailwindcss.com/)
- **Animations**: [Framer Motion](https://www.framer.com/motion/)
- **i18n**: [next-intl](https://next-intl-docs.vercel.app/)

## Prerequisites

- Node.js 18+
- npm, yarn, pnpm, or bun
- PostgreSQL database
- Anthropic API key
- Deepgram API key (for speech-to-text)
- ElevenLabs API key (for text-to-speech)
- Brevo account (for email)

## Getting Started

### 1. Install dependencies

```bash
npm install
```

### 2. Environment variables

Create a `.env.local` file in the root directory:

```env
# PostgreSQL Database
DATABASE_URL="postgresql://username:password@localhost:5432/database_name"
DIRECT_URL="postgresql://username:password@localhost:5432/database_name"

# Brevo (Email Service)
BREVO_API_KEY=your_brevo_api_key
BREVO_SENDER_EMAIL=no-reply@example.com

# Anthropic (AI)
ANTHROPIC_API_KEY=your_anthropic_api_key

# Deepgram (Speech-to-Text)
DEEPGRAM_API_KEY=your_deepgram_api_key

# ElevenLabs (Text-to-Speech)
ELEVENLABS_API_KEY=your_elevenlabs_api_key

# App URL
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

### 3. Database setup

Set up the database schema and seed initial data using Prisma:

```bash
# Create database schema from Prisma schema
npx prisma migrate dev

# Seed the database with medication data
npx prisma db seed
```

The seed data includes:
- **Medications** - Drug catalog (pain relief, allergy, digestive, sleep aids, vitamins, etc.)
- **Symptoms** - Symptom definitions and common causes
- **Drug Interactions** - Known medication interaction data

Seed data is defined in `prisma/seed.ts`

### 4. Run the development server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Project Structure

```
src/
├── app/
│   ├── [locale]/           # Localized pages (en, de, he)
│   │   ├── admin/          # Admin dashboard
│   │   ├── auth/           # Login & registration
│   │   ├── chat/           # Chat interface
│   │   └── voice/          # Voice interface
│   ├── api/                # API routes
│   │   ├── chat/           # Chat endpoint
│   │   ├── voice/          # Voice synthesis & transcription
│   │   ├── admin/          # Admin API
│   │   └── logs/           # Logging API
│   └── fonts/              # Custom fonts
├── components/
│   ├── admin/              # Admin components
│   ├── chat/               # Chat UI components
│   ├── landing/            # Landing page sections
│   ├── layout/             # Header, Footer, Navigation
│   ├── providers/          # Context providers
│   ├── shared/             # Reusable components
│   ├── ui/                 # UI primitives
│   └── voice/              # Voice interface components
├── contexts/               # React contexts (Auth)
├── hooks/                  # Custom hooks
├── i18n/                   # Internationalization config
├── lib/
│   ├── anthropic/          # Claude AI integration
│   ├── auth/               # Authentication utilities
│   ├── cache/              # Caching layer
│   ├── db/                 # Database client (Prisma)
│   └── email/              # Email service (Brevo)
└── types/                  # TypeScript type definitions
```

## Available Scripts

```bash
npm run dev      # Start development server
npm run build    # Build for production
npm run start    # Start production server
npm run lint     # Run ESLint
```

## AI Capabilities

The assistant uses specialized tools to help customers:

| Tool | Description |
|------|-------------|
| `get_medication_info` | Retrieve medication details |
| `find_medication_for_symptom` | Find OTC medications for symptoms |
| `check_stock` | Check pharmacy stock availability |
| `get_alternatives` | Find generic alternatives |
| `check_interactions` | Check for drug interactions |
| `transfer_to_pharmacist` | Escalate to human pharmacist |

## Safety Guidelines

The AI assistant follows strict safety protocols:

- **No medical advice** - Only provides factual medication information
- **No diagnosis** - Recommends consulting healthcare professionals
- **Privacy** - Never reveals internal stock quantities or supplier info
- **Emergency handling** - Immediate pharmacist transfer for safety concerns

## Troubleshooting

### Common Setup Issues

#### Microphone Permissions

**Problem**: Voice interface doesn't work or microphone not detected

**Solutions**:
- **Browser permissions**: Ensure your browser has microphone access enabled
  - Chrome: Click the lock icon in the address bar → Site settings → Microphone → Allow
  - Firefox: Click the shield icon → Permissions → Microphone → Allow
  - Safari: Safari → Preferences → Websites → Microphone → Allow for localhost
- **System permissions**: Check that your browser has microphone access at the OS level
  - macOS: System Preferences → Security & Privacy → Privacy → Microphone
  - Windows: Settings → Privacy → Microphone
- **HTTPS requirement**: Microphone access requires HTTPS in production (localhost works over HTTP)
- **Verify device**: Test your microphone in another application to ensure it's working

#### API Key Errors

**Problem**: "Invalid API key" or authentication failures

**Solutions**:
- **Check `.env.local` file**: Ensure all keys are present and properly formatted
  ```env
  ANTHROPIC_API_KEY=sk-ant-...
  DEEPGRAM_API_KEY=...
  NEXT_PUBLIC_SUPABASE_URL=https://...
  NEXT_PUBLIC_SUPABASE_ANON_KEY=...
  ```
- **No quotes needed**: Environment variables should not be wrapped in quotes
- **Restart dev server**: Changes to `.env.local` require restarting `npm run dev`
- **Verify keys**: Double-check that keys are copied completely without extra spaces
- **Check key validity**: Ensure API keys haven't expired or been revoked
- **Supabase URL format**: Must include `https://` and end with `.supabase.co`

#### Database Connection Issues

**Problem**: "Connection failed" or timeout errors with Supabase

**Solutions**:
- **PgBouncer vs Direct Connection**:
  - For **serverless environments** (Vercel, Netlify): Use the **connection pooling URL** (port 6543)
    ```env
    NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
    ```
  - For **long-running servers** or **local development**: Direct connection (port 5432) works fine
  - **Important**: The Supabase client libraries handle pooling automatically - you typically don't need to modify URLs
- **Check Supabase project status**: Ensure your Supabase project is active (not paused)
- **Database setup**: Verify all SQL scripts have been run in order
  1. `setup-database.sql`
  2. `seed-data.sql`
  3. `complete-setup.sql`
- **Row Level Security (RLS)**: If queries fail unexpectedly, check RLS policies in Supabase dashboard
- **Connection limits**: Free tier has connection limits - use pooling for production

#### CORS Issues

**Problem**: "CORS policy blocked" errors in browser console

**Solutions**:
- **Development**: CORS shouldn't be an issue on localhost
- **Production deployment**:
  - Ensure your Supabase project has the correct allowed origins
  - Add your domain in Supabase Dashboard → Authentication → URL Configuration
  - Add to both "Site URL" and "Redirect URLs"
- **API routes**: Next.js API routes should be on the same domain (no CORS needed)
- **Deepgram**: CORS is handled server-side through API routes, not client-side
- **Check browser console**: Look for specific blocked origins and whitelist them

#### ElevenLabs Voice Issues

**Problem**: Voice synthesis not working or voice ID errors

**Solutions**:
- **Voice ID format**: ElevenLabs voice IDs are alphanumeric strings (e.g., `21m00Tcm4TlvDq8ikWAM`)
- **Get available voices**:
  ```bash
  curl https://api.elevenlabs.io/v1/voices \
    -H "xi-api-key: YOUR_API_KEY"
  ```
- **Voice IDs location**: Voice IDs are hardcoded in `src/app/api/voice/synthesize/route.ts`
  - Current voices configured: Sarah (EN), Daniel (DE), Lily (HE)
  - To customize: Edit the `VOICE_IDS` object in the `synthesize/route.ts` file
  - Example: Change `en: 'EXAVITQu4vr4xnSDxMaL'` to your preferred voice ID
- **Voice Service Architecture**:
  - **ElevenLabs** is used for TTS (text-to-speech / synthesis)
  - **Deepgram** is used for STT (speech-to-text / transcription)
  - Both API keys are required for full voice functionality
- **API key location**: If using ElevenLabs, add to `.env.local`:
  ```env
  ELEVENLABS_API_KEY=your_api_key_here
  ```

### Runtime Issues

#### Chat Not Responding

**Problem**: Messages sent but no response from AI

**Solutions**:
- Check browser console for errors
- Verify Anthropic API key is valid and has credits
- Check Network tab for failed API requests
- Ensure `/api/chat` route is accessible
- Check server logs for error messages

#### Voice Transcription Failing

**Problem**: Speech not converting to text

**Solutions**:
- Verify Deepgram API key is valid
- Check audio format compatibility (webm, wav supported)
- Ensure stable internet connection
- Check `/api/voice/transcribe` endpoint in Network tab
- Verify microphone is producing audio (check browser's audio indicator)

#### Data Not Persisting

**Problem**: Conversations not saved or user data lost

**Solutions**:
- Check Supabase connection is active
- Verify authentication is working (user logged in)
- Check browser console for database errors
- Ensure RLS policies allow writes for authenticated users
- Verify table structures match schema in SQL scripts

### Getting Help

If you encounter issues not covered here:

1. **Check the browser console** for error messages
2. **Check server logs** (`npm run dev` terminal output)
3. **Review Supabase logs** in the Supabase dashboard
4. **Verify environment variables** are correctly set
5. **Try the database setup again** if medication data is missing

## Deployment

### Vercel

1. Import the project in Vercel
2. Add environment variables
3. Deploy

### Other Platforms

The app can be deployed to any platform that supports Next.js (AWS Amplify, Railway, Render, Docker).
