# Trade Wise Website - AI Agent Guidelines

## Project Overview
This is the marketing website for Trade Wise, an automated trading software that claims to deliver 25-40% annual returns with 24/7 automated trading. The site is built as a single HTML file with embedded JavaScript and CSS.

## Key Components
- **Main page**: `index.html` - Contains the complete marketing website with hero section, features, and call-to-action elements
- **Deployment**: `deploy.sh` - Bash script for deploying to Nginx server
- **Nginx config**: `nginx.conf` - Server configuration for the live site
- **Assets**: `logo.png`, `ref.png` - Static media files

## Technical Details
- Uses Tailwind CSS for styling with custom color themes
- Implements animated SVG background using JavaScript
- Integrated PayPal checkout buttons for purchasing access
- Responsive design with mobile-first approach
- Custom color gradients and animations for visual appeal
- Dark theme with light/dark mode toggle functionality

## Key Patterns
1. **CSS-in-JS**: Uses Tailwind's `tailwind.config` to define custom colors, animations, and themes
2. **Dynamic SVG Background**: Animated wave pattern generated through JavaScript
3. **PayPal Integration**: Hosted buttons from PayPal for sales conversion
4. **Theme Toggle**: Light/dark mode switching functionality
5. **Responsive Design**: Mobile-first responsive layout using Tailwind classes

## Deployment Process
1. Run `deploy.sh` to:
   - Update system packages
   - Install Nginx
   - Copy HTML and config files to appropriate locations
   - Restart Nginx service
   - Configure firewall rules

## Developer Workflow
- No build process required - pure HTML/CSS/JS
- Changes made directly to `index.html` for updates
- Deploy using the provided bash script
- Custom SVG animations are fully contained in JavaScript within the HTML file

## Important Notes
- The site is designed for marketing purposes with conversion-focused elements
- All JavaScript is embedded in the HTML file, no external dependencies beyond CDN-hosted libraries
- The animated background is generated dynamically through JavaScript
- PayPal integration uses hosted buttons for sales conversion
- Content emphasizes returns and automated trading benefits to attract investors

## File Structure
```
/
├── index.html          # Main marketing website
├── deploy.sh           # Deployment script
├── nginx.conf          # Nginx server configuration
├── logo.png            # Website logo
└── ref.png             # Reference image (likely for marketing)
```

This is a straightforward static site with embedded JavaScript animations and CDN dependencies. No complex build system or package management required.