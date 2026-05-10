# Professional Domain Setup

Your portfolio is configured for the professional domain: **mofidulmoktar.com**

## Setup Instructions

### Netlify Deployment
1. Connect your domain to Netlify via your domain registrar's DNS settings
2. Point your domain's nameservers to Netlify's nameservers, or
3. Add these DNS records to your registrar:
   - Type: A | Name: @ | Value: `75.2.60.5`
   - Type: CNAME | Name: www | Value: `mofidulmoktar.netlify.app`

### Vercel Deployment
1. Add your domain in Vercel dashboard
2. Configure DNS records as shown in Vercel's dashboard, or
3. Point nameservers to Vercel

### Local Testing
- Local development: `npm run dev` or `npm start`
- Production domain: https://mofidulmoktar.com

## Configuration Files Updated
- ✅ `netlify.toml` - Production context configured
- ✅ `vercel.json` - Project name set to "mofidulmoktar"
- ✅ `package.json` - Updated with professional domain reference
- ✅ `server.js` - Added domain to console output

Your portfolio is ready to deploy with the professional domain!
