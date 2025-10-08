# 🚀 Quick Start Guide

Get Adorable running locally in just a few minutes!

## Prerequisites

Make sure you have these installed:
- **Node.js** (v18 or higher)
- **PostgreSQL** (running locally)
- **Redis** (running locally)

## Step 1: Install Dependencies

```bash
npm install
```

## Step 2: Set Up Environment Variables

Create a `.env` file in the root directory with:

```env
# Database - Update with your PostgreSQL credentials
DATABASE_URL=postgresql://localhost:5432/adorable

# Redis
REDIS_URL=redis://localhost:6379

# Google Gemini API - Get yours at https://aistudio.google.com/app/apikey
GOOGLE_GENERATIVE_AI_API_KEY=your_gemini_api_key_here

# Freestyle API - Get yours at https://admin.freestyle.sh/dashboard/api-tokens
FREESTYLE_API_KEY=your_freestyle_api_key_here

# Stack Auth - Get yours at https://app.stack-auth.com
NEXT_PUBLIC_STACK_PROJECT_ID=your_project_id
NEXT_PUBLIC_STACK_PUBLISHABLE_CLIENT_KEY=your_publishable_key
STACK_SECRET_SERVER_KEY=your_secret_key

# Preview Domain (Optional)
PREVIEW_DOMAIN=your_domain.com
```

## Step 3: Create Database

```bash
createdb adorable
```

Or if you need to specify a user:
```bash
createdb -U postgres adorable
```

## Step 4: Initialize Database Schema

```bash
npx drizzle-kit push
```

## Step 5: Start Redis

If using Docker:
```bash
docker run --name adorable-redis -p 6379:6379 -d redis
```

Or if Redis is already installed locally:
```bash
redis-server
```

Verify Redis is running:
```bash
redis-cli ping
# Should return: PONG
```

## Step 6: Test Gemini Integration (Optional)

```bash
npx tsx test/test-gemini.ts
```

You should see:
```
✅ API Key found
🤖 Model: gemini-flash-latest
📤 Sending test message...
📥 Response received:
Hello from Gemini!
✅ Gemini integration is working correctly!
```

## Step 7: Run Development Server

```bash
npm run dev
```

## Step 8: Open in Browser

Navigate to [http://localhost:3000](http://localhost:3000)

🎉 **You're ready to build!**

## Common Issues & Solutions

### Issue: "Database connection failed"
- Check if PostgreSQL is running: `pg_isready`
- Verify DATABASE_URL in `.env` matches your PostgreSQL setup
- Default PostgreSQL port is 5432

### Issue: "Redis connection failed"
- Check if Redis is running: `redis-cli ping`
- Verify REDIS_URL in `.env` is correct
- Default Redis port is 6379

### Issue: "Invalid API key"
- Make sure you're using `GOOGLE_GENERATIVE_AI_API_KEY` (not `GEMINI_API_KEY`)
- Get a valid API key from [Google AI Studio](https://aistudio.google.com/app/apikey)
- API key should start with `AIza...`

### Issue: "Freestyle API error"
- Get your API key from [Freestyle Dashboard](https://admin.freestyle.sh/dashboard/api-tokens)
- Make sure you're logged in to Freestyle

### Issue: "Stack Auth error"
- Create a project at [Stack Auth](https://app.stack-auth.com)
- In Configuration > Domains, enable "Allow all localhost callbacks for development"
- Copy all three keys to your `.env` file

## What's Next?

1. **Try creating your first app** - Use the chat interface to describe what you want to build
2. **Check the preview** - See your app update in real-time as the AI builds it
3. **Customize the AI** - Edit `src/lib/system.ts` to change how the AI behaves
4. **Add tools** - Create new tools in `src/tools/` to extend AI capabilities
5. **Deploy** - Run `npm run build` and deploy to your favorite platform

## Getting Help

- 📖 Read the [README.md](./README.md) for full documentation
- 🔧 Check [MIGRATION_SUMMARY.md](./MIGRATION_SUMMARY.md) for technical details
- 📚 See [docs/forking.md](./docs/forking.md) for customization guide
- 🔍 Review [src/lib/README.md](./src/lib/README.md) for API documentation

## Key Features to Try

- **Chat with AI** - Natural language interface for building apps
- **Live Preview** - See changes in real-time
- **Git Integration** - All changes are version controlled
- **Tool Usage** - AI can use tools like file editing, terminal commands
- **Memory** - AI remembers context across conversations

Happy building! 🚀
