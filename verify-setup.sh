#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🔍 Adorable Setup Verification${NC}\n"

# Check Node.js
echo -e "${YELLOW}Checking Node.js...${NC}"
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo -e "${GREEN}✓${NC} Node.js installed: $NODE_VERSION"
else
    echo -e "${RED}✗${NC} Node.js not found"
    exit 1
fi

# Check npm
echo -e "${YELLOW}Checking npm...${NC}"
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm -v)
    echo -e "${GREEN}✓${NC} npm installed: $NPM_VERSION"
else
    echo -e "${RED}✗${NC} npm not found"
    exit 1
fi

# Check if node_modules exists
echo -e "${YELLOW}Checking dependencies...${NC}"
if [ -d "node_modules" ]; then
    echo -e "${GREEN}✓${NC} node_modules exists"
else
    echo -e "${RED}✗${NC} node_modules not found. Run: npm install"
    exit 1
fi

# Check PostgreSQL
echo -e "${YELLOW}Checking PostgreSQL...${NC}"
if command -v psql &> /dev/null; then
    echo -e "${GREEN}✓${NC} PostgreSQL installed"
    if pg_isready &> /dev/null; then
        echo -e "${GREEN}✓${NC} PostgreSQL is running"
    else
        echo -e "${RED}✗${NC} PostgreSQL is not running"
    fi
else
    echo -e "${YELLOW}⚠${NC} psql command not found (PostgreSQL might still be running)"
fi

# Check Redis
echo -e "${YELLOW}Checking Redis...${NC}"
if command -v redis-cli &> /dev/null; then
    if redis-cli ping &> /dev/null; then
        echo -e "${GREEN}✓${NC} Redis is running"
    else
        echo -e "${RED}✗${NC} Redis is not running. Start it with: redis-server"
    fi
else
    echo -e "${RED}✗${NC} redis-cli not found. Install Redis or use Docker"
fi

# Check .env file
echo -e "\n${YELLOW}Checking environment variables...${NC}"
if [ -f ".env" ]; then
    echo -e "${GREEN}✓${NC} .env file exists"

    # Check required variables
    REQUIRED_VARS=(
        "DATABASE_URL"
        "REDIS_URL"
        "GOOGLE_GENERATIVE_AI_API_KEY"
        "FREESTYLE_API_KEY"
        "NEXT_PUBLIC_STACK_PROJECT_ID"
        "NEXT_PUBLIC_STACK_PUBLISHABLE_CLIENT_KEY"
        "STACK_SECRET_SERVER_KEY"
    )

    for var in "${REQUIRED_VARS[@]}"; do
        if grep -q "^${var}=" .env && ! grep -q "^${var}=\s*$" .env; then
            echo -e "${GREEN}✓${NC} $var is set"
        else
            echo -e "${RED}✗${NC} $var is missing or empty"
        fi
    done
else
    echo -e "${RED}✗${NC} .env file not found"
    exit 1
fi

# Check database connection
echo -e "\n${YELLOW}Checking database...${NC}"
DB_URL=$(grep "^DATABASE_URL=" .env | cut -d'=' -f2-)
if [ ! -z "$DB_URL" ]; then
    # Extract database name from URL
    DB_NAME=$(echo $DB_URL | sed -n 's/.*\/\([^?]*\).*/\1/p')
    if [ ! -z "$DB_NAME" ]; then
        if psql -lqt 2>/dev/null | cut -d \| -f 1 | grep -qw "$DB_NAME"; then
            echo -e "${GREEN}✓${NC} Database '$DB_NAME' exists"
        else
            echo -e "${RED}✗${NC} Database '$DB_NAME' not found. Create it with: createdb $DB_NAME"
        fi
    fi
fi

# Check Gemini integration
echo -e "\n${YELLOW}Checking Gemini integration...${NC}"
if [ -f "test/test-gemini.ts" ]; then
    echo -e "${BLUE}ℹ${NC} Run 'npx tsx test/test-gemini.ts' to test Gemini API"
fi

# Check if @ai-sdk/google is installed
if [ -d "node_modules/@ai-sdk/google" ]; then
    echo -e "${GREEN}✓${NC} @ai-sdk/google package installed"
else
    echo -e "${RED}✗${NC} @ai-sdk/google package not found"
fi

# Summary
echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}Summary${NC}\n"
echo -e "✅ Next steps:"
echo -e "   1. Ensure all ${RED}✗${NC} items above are fixed"
echo -e "   2. Run: ${GREEN}npx tsx test/test-gemini.ts${NC}"
echo -e "   3. Run: ${GREEN}npm run dev${NC}"
echo -e "   4. Open: ${GREEN}http://localhost:3000${NC}"
echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"
