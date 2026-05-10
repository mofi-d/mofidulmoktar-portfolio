#!/bin/bash

# Portfolio Deployment Script
# This script helps deploy your portfolio to various platforms

set -e

echo "🚀 Portfolio Deployment Script"
echo "=============================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    print_error "index.html not found. Please run this script from the portfolio root directory."
    exit 1
fi

# Function to start local development server
start_dev() {
    print_status "Starting local development server..."
    print_status "Visit: http://localhost:8000"
    python3 -m http.server 8000
}

# Function to build for production (optimize assets)
build_prod() {
    print_status "Building for production..."

    # Create dist directory
    mkdir -p dist

    # Copy all files to dist
    cp -r *.html *.css *.js dist/ 2>/dev/null || true

    # Minify CSS (if you have tools installed)
    if command -v csso &> /dev/null; then
        print_status "Minifying CSS..."
        csso styles.css --output dist/styles.min.css
        sed -i '' 's/styles\.css/styles.min.css/g' dist/index.html
    fi

    # Minify JS (if you have tools installed)
    if command -v terser &> /dev/null; then
        print_status "Minifying JavaScript..."
        terser script.js --output dist/script.min.js
        sed -i '' 's/script\.js/script.min.js/g' dist/index.html
    fi

    print_status "Build complete! Files ready in 'dist/' directory"
}

# Function to deploy to GitHub Pages
deploy_github() {
    print_status "Deploying to GitHub Pages..."

    if ! git remote get-url origin &> /dev/null; then
        print_error "No Git remote found. Please set up your GitHub repository first."
        print_status "Run: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
        exit 1
    fi

    # Build for production
    build_prod

    # Create a temporary branch for GitHub Pages
    git checkout -b gh-pages-deploy
    cp -r dist/* .
    git add .
    git commit -m "Deploy to GitHub Pages" || true
    git push origin gh-pages-deploy --force

    # Switch back to main
    git checkout main

    print_status "Deployed to GitHub Pages!"
    print_status "Your site should be available at: https://YOUR_USERNAME.github.io/YOUR_REPO"
}

# Function to create a simple Node.js server
create_server() {
    print_status "Creating a simple Node.js server..."

    cat > server.js << 'EOF'
const express = require('express');
const path = require('path');
const app = express();
const port = process.env.PORT || 3000;

// Serve static files
app.use(express.static(path.join(__dirname, 'dist')));

// Fallback to index.html for SPA routing
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'dist', 'index.html'));
});

app.listen(port, () => {
  console.log(`🚀 Portfolio server running at http://localhost:${port}`);
  console.log(`📱 Open in browser: http://localhost:${port}`);
});
EOF

    print_status "Server created! Run with: node server.js"
    print_status "Or deploy to: Heroku, Railway, Render, etc."
}

# Function to create Dockerfile
create_docker() {
    print_status "Creating Dockerfile for containerization..."

    cat > Dockerfile << 'EOF'
FROM nginx:alpine

# Copy built files to nginx
COPY dist/ /usr/share/nginx/html/

# Copy nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
EOF

    # Create nginx config
    cat > nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;

    server {
        listen 80;
        server_name localhost;
        root /usr/share/nginx/html;
        index index.html;

        # Enable gzip compression
        gzip on;
        gzip_vary on;
        gzip_min_length 1024;
        gzip_types text/plain text/css text/xml text/javascript application/javascript application/xml+rss application/json;

        # Security headers
        add_header X-Frame-Options "SAMEORIGIN" always;
        add_header X-Content-Type-Options "nosniff" always;
        add_header X-XSS-Protection "1; mode=block" always;

        location / {
            try_files $uri $uri/ /index.html;
        }

        # Cache static assets
        location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
            expires 1y;
            add_header Cache-Control "public, immutable";
        }
    }
}
EOF

    print_status "Docker setup created!"
    print_status "Build with: docker build -t portfolio ."
    print_status "Run with: docker run -p 8080:80 portfolio"
}

# Main menu
show_menu() {
    echo
    echo "Choose a deployment option:"
    echo "1) Start local development server"
    echo "2) Build for production"
    echo "3) Deploy to GitHub Pages"
    echo "4) Create Node.js server"
    echo "5) Create Docker setup"
    echo "6) Exit"
    echo
    read -p "Enter your choice (1-6): " choice
}

# Main logic
case "${1:-}" in
    "dev"|"start")
        start_dev
        ;;
    "build")
        build_prod
        ;;
    "github"|"gh-pages")
        deploy_github
        ;;
    "server"|"node")
        create_server
        ;;
    "docker")
        create_docker
        ;;
    *)
        show_menu
        case $choice in
            1)
                start_dev
                ;;
            2)
                build_prod
                ;;
            3)
                deploy_github
                ;;
            4)
                create_server
                ;;
            5)
                create_docker
                ;;
            6)
                print_status "Goodbye!"
                exit 0
                ;;
            *)
                print_error "Invalid choice. Exiting."
                exit 1
                ;;
        esac
        ;;
esac