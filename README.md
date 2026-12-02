# Ergaa Delivery - Service Provider – PWA

## Files
- index.html – the full application
- sw.js – service worker (offline cache, background sync, push, widget)
- manifest.json – install / PWABuilder settings
- icon-192.png, icon-512.png – PNG app icons (any & maskable)
- screenshot-mobile.png, screenshot-wide.png – store & PWABuilder screenshots
- widgets/ – Adaptive Card widget template and data
- .well-known/assetlinks.json – Android TWA Digital Asset Links (replace SHA-256 fingerprint before publishing)
- _headers – no-cache rules for Netlify / Cloudflare Pages
- changelog.json – release notes
- SUPABASE_SETUP.sql – Supabase RLS policy setup

## Run locally (do NOT double-click index.html – service workers need http)
    python -m http.server 8080
then open http://localhost:8080

## Deploy (HTTPS required)
Upload the whole folder (keep the folder structure) to GitHub Pages, Netlify, Vercel, or Cloudflare Pages.
