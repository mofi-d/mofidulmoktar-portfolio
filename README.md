# Mofidul Moktar - Portfolio

A modern, responsive portfolio website built with clean HTML, CSS, and JavaScript.

## 🚀 Quick Start

### Option 1: Simple Local Development
```bash
# Start development server
npm run dev
# or
python3 -m http.server 8000
```
Visit: http://localhost:8000

### Option 2: Full-Featured Server
```bash
# Install dependencies
npm install

# Start production server
npm start
```
Visit: http://localhost:3000

## 📦 Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/mofidulmoktar/mofidulmoktar-portfolio.git
   cd mofidulmoktar-portfolio
   ```

2. **Install dependencies** (for advanced features)
   ```bash
   npm install
   ```

3. **Start development**
   ```bash
   npm run dev          # Simple server
   npm start           # Full server with optimizations
   npm run serve       # Production server
   ```

## 🛠️ Available Scripts

- `npm run dev` - Start simple development server (Python)
- `npm start` - Start production server (Node.js/Express)
- `npm run serve` - Alternative production server
- `npm run build` - Build for production (copy files to dist/)
- `npm run preview` - Preview production build
- `npm run deploy` - Run deployment script
- `./deploy.sh` - Interactive deployment menu

## 🚀 Deployment Options

### 1. GitHub Pages (Free)
```bash
./deploy.sh github
```
Or enable GitHub Actions in repository settings.

### 2. Netlify (Free with CDN)
- Connect your GitHub repo to Netlify
- Automatic deployments on push
- Custom domain support

### 3. Vercel (Free with CDN)
- Connect your GitHub repo to Vercel
- Automatic deployments on push
- Custom domain support

### 4. Docker (Containerized)
```bash
./deploy.sh docker
docker build -t portfolio .
docker run -p 8080:80 portfolio
```

### 5. Traditional Hosting
- Upload files to any web server
- Works on Apache, Nginx, or any static hosting

## 📁 Project Structure

```
portfolio/
├── index.html          # Main portfolio page
├── styles.css          # Responsive styling
├── script.js           # Interactive functionality
├── server.js           # Node.js server (optional)
├── package.json        # NPM configuration
├── deploy.sh           # Deployment script
├── vercel.json         # Vercel configuration
├── netlify.toml        # Netlify configuration
├── .github/
│   └── workflows/
│       └── deploy.yml  # GitHub Actions
├── README.md           # This file
└── .gitignore          # Git exclusions
```